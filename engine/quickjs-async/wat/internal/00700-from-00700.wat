  ;; Function 700
  (func $fn_700 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i64)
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
      local.set 4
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_330
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 3
      local.get 4
      local.get 1
      i64.const -4294967296
      i64.and
      i64.const -42949672960
      i64.eq
      global.get 1
      select
      local.tee 4
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 2
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 12426
          i32.const 0
          call $fn_150
          i32.const 1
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
    local.get 2
    local.get 4
    i32.store offset=12
    local.get 2
    local.get 3
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 701
  (func $fn_701 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i64)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=4 align=4
      local.set 1
      local.get 2
      i32.load offset=12
      local.set 2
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
      loop  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i64.const 32
            i64.shr_u
            i32.wrap_i64
            local.tee 3
            i32.const 8
            i32.sub
            i32.const -17
            i32.lt_u
            local.set 2
            i32.const 8
            local.get 3
            local.get 2
            select
            local.tee 3
            i32.const 9
            i32.add
            local.set 2
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 2
                      br_table 6 (;@3;) 1 (;@8;) 4 (;@5;) 4 (;@5;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 1 (;@8;) 5 (;@4;) 1 (;@8;) 3 (;@6;) 0 (;@9;)
                    end
                    local.get 3
                    i32.const 7
                    i32.eq
                    br_if 5 (;@3;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 5843
                  i32.const 0
                  call $fn_23
                  i32.const 1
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
                  return
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i64.const 4294967295
                i64.and
                i64.const 30064771072
                i64.or
                return
              end
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_700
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
            if  ;; label = @5
              local.get 1
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.ne
              local.tee 3
              br_if 3 (;@2;)
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 1
            call $fn_182
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.ne
            local.tee 3
            br_if 2 (;@2;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i64.const 0)
  ;; Function 702
  (func $fn_702 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=8 align=4
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 4
      local.get 3
      i64.load offset=20 align=4
      local.set 12
      local.get 3
      i64.load offset=28 align=4
      local.set 13
      local.get 3
      i32.load offset=36
      local.set 5
      local.get 3
      i32.load offset=40
      local.set 6
      local.get 3
      i32.load offset=44
      local.set 7
      local.get 3
      i32.load offset=48
      local.set 9
      local.get 3
      i32.load offset=52
      local.set 10
      local.get 3
      i32.load offset=56
      local.set 11
      local.get 3
      i32.load offset=4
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
      block (result i32)  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.wrap_i64
                local.set 6
                local.get 2
                i64.const -4294967296
                i64.and
                local.tee 12
                i64.const -30064771072
                i64.eq
                local.set 4
              end
              local.get 9
              local.get 4
              global.get 1
              select
              local.tee 9
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const 0
                  local.tee 5
                  local.get 6
                  i32.load offset=4
                  i32.const 2147483647
                  i32.and
                  local.tee 10
                  i32.eqz
                  local.tee 4
                  br_if 5 (;@2;)
                  drop
                  i64.const 8589934592
                  local.set 13
                end
                loop  ;; label = @7
                  local.get 12
                  local.get 13
                  global.get 1
                  select
                  local.set 12
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      loop  ;; label = @10
                        local.get 10
                        local.get 7
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.const 2
                        i32.shl
                        i32.load offset=29280
                        i32.lt_u
                        local.tee 5
                        br_if 2 (;@8;)
                        local.get 7
                        i32.const 3
                        i32.shl
                        local.set 5
                        local.get 4
                        local.set 7
                        local.get 1
                        local.get 5
                        i32.add
                        local.tee 4
                        i64.load
                        local.tee 13
                        i64.const -4294967296
                        i64.and
                        i64.const 8589934592
                        i64.eq
                        local.tee 5
                        br_if 0 (;@10;)
                      end
                      local.get 4
                      i64.const 8589934592
                      i64.store
                      local.get 12
                      i64.const -4294967296
                      i64.and
                      i64.const 8589934592
                      i64.eq
                      local.tee 4
                      br_if 2 (;@7;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.eqz
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 13
                      local.get 12
                      call $fn_244
                      i32.const 0
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 13
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 13
                      i64.const -4294967296
                      i64.and
                      local.tee 12
                      i64.const 25769803776
                      i64.ne
                      local.tee 4
                      br_if 2 (;@7;)
                      br 6 (;@3;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  i64.const -4294967296
                  i64.and
                  local.tee 13
                  i64.const 8589934592
                  i64.ne
                  local.set 4
                end
                block  ;; label = @7
                  local.get 4
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i64.const -38654705664
                      i64.ge_u
                      local.tee 4
                      if  ;; label = @10
                        local.get 6
                        local.get 6
                        i32.load
                        i32.const 1
                        i32.add
                        local.tee 4
                        i32.store
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 1
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 12
                      local.get 2
                      call $fn_244
                      i32.const 1
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i64.const -4294967296
                      i64.and
                      local.tee 12
                      i64.const 25769803776
                      i64.eq
                      local.tee 4
                      br_if 6 (;@3;)
                      br 2 (;@7;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i64.const -38654705664
                    i64.lt_u
                    local.tee 4
                    br_if 1 (;@7;)
                    local.get 6
                    local.get 6
                    i32.load
                    i32.const 1
                    i32.add
                    local.tee 4
                    i32.store
                  end
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i32.const 3
                    i32.shl
                    local.get 1
                    i32.add
                    local.tee 4
                    i64.load
                    local.tee 13
                    i64.const -4294967296
                    i64.and
                    local.tee 12
                    i64.const 8589934592
                    i64.eq
                    local.tee 5
                    br_if 3 (;@5;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 13
                    local.get 2
                    call $fn_244
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    i64.const 8589934592
                    i64.store
                    local.get 7
                    i32.const 1
                    i32.add
                    local.set 7
                    local.get 2
                    i64.const -4294967296
                    i64.and
                    local.tee 12
                    i64.const 25769803776
                    i64.ne
                    local.tee 4
                    br_if 1 (;@7;)
                  end
                end
                global.get 1
                i32.eqz
                br_if 3 (;@3;)
              end
              local.get 9
              i32.eqz
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i64.load offset=16
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  local.get 2
                  call $fn_702
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 4
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i64.load offset=24
                  local.set 2
                  i32.const 1
                  local.set 11
                  br 3 (;@4;)
                end
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 2
            i64.store
            i32.const 0
            br 2 (;@2;)
          end
        end
        local.get 5
        i32.const -1
        global.get 1
        select
      end
      local.set 5
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        local.get 5
        local.get 11
        select
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i64.store offset=8 align=4
    local.get 3
    local.get 4
    i32.store offset=16
    local.get 3
    local.get 12
    i64.store offset=20 align=4
    local.get 3
    local.get 13
    i64.store offset=28 align=4
    local.get 3
    local.get 5
    i32.store offset=36
    local.get 3
    local.get 6
    i32.store offset=40
    local.get 3
    local.get 7
    i32.store offset=44
    local.get 3
    local.get 9
    i32.store offset=48
    local.get 3
    local.get 10
    i32.store offset=52
    local.get 3
    local.get 11
    i32.store offset=56
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i32.const 0)
  ;; Function 703
  (func $fn_703 (type 6) (param i32 i32 i32)
    (local i32)
    local.get 1
    i32.const 16
    i32.add
    local.set 3
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      i32.const 0
      i32.ge_s
      if  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 1
          local.get 2
          i32.eq
          br_if 2 (;@1;)
          local.get 0
          local.get 1
          i32.const 1
          i32.shl
          i32.add
          local.get 1
          local.get 3
          i32.add
          i32.load8_u
          i32.store16
          local.get 1
          i32.const 1
          i32.add
          local.set 1
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 2
      i32.const 1
      i32.shl
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      local.get 1
      memory.copy
    end)
  ;; Function 704
  (func $fn_704 (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i64)
    local.get 0
    local.get 3
    local.get 3
    i64.extend_i32_u
    local.get 1
    local.get 4
    i64.extend_i32_u
    local.get 1
    local.get 2
    i32.const 31
    i32.shr_s
    local.tee 0
    i32.sub
    i64.extend_i32_u
    i64.mul
    local.get 0
    local.get 3
    i32.and
    local.get 2
    i32.add
    i64.extend_i32_u
    i64.add
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    i32.add
    local.tee 0
    i64.extend_i32_u
    i64.const -1
    i64.xor
    i64.mul
    local.get 2
    i64.extend_i32_u
    local.get 1
    i64.extend_i32_u
    i64.const 32
    i64.shl
    i64.or
    i64.add
    local.tee 5
    i64.const 32
    i64.shr_u
    i32.wrap_i64
    local.tee 1
    i32.and
    local.get 5
    i32.wrap_i64
    i32.add
    i32.store
    local.get 0
    local.get 1
    i32.add
    i32.const 1
    i32.add)
  ;; Function 705
  (func $fn_705 (type 13) (param i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.set 5
    local.get 1
    i32.load offset=4
    local.tee 7
    i32.const 3
    i32.sub
    local.tee 8
    i32.const 0
    local.get 8
    i32.const 0
    i32.gt_s
    select
    local.set 11
    local.get 1
    i32.const 4
    i32.add
    local.get 7
    i32.const 2
    i32.shl
    i32.add
    i32.load
    local.tee 2
    i32.const 31
    i32.shr_u
    local.set 3
    local.get 2
    i32.const 31
    i32.shr_s
    local.set 9
    local.get 1
    i32.const 8
    i32.add
    local.set 10
    i32.const 0
    local.set 1
    loop (result i64)  ;; label = @1
      local.get 1
      local.get 11
      i32.eq
      if (result i64)  ;; label = @2
        i32.const 0
        local.set 1
        loop  ;; label = @3
          local.get 1
          i32.const 3
          i32.eq
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 4
            local.get 1
            local.get 8
            i32.add
            local.tee 2
            i32.const 0
            i32.ge_s
            if  ;; label = @5
              local.get 10
              local.get 2
              i32.const 2
              i32.shl
              i32.add
              i32.load
              local.get 9
              i32.xor
              local.tee 2
              local.get 3
              i32.add
              local.tee 4
              local.get 2
              i32.lt_u
              local.set 3
            end
            local.get 5
            i32.const 4
            i32.add
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            local.get 4
            i32.store
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            br 1 (;@3;)
          end
        end
        local.get 6
        i32.const 0
        i32.ne
        i64.extend_i32_u
        local.get 5
        i64.load32_u offset=4
        i64.const 32
        i64.shl
        i64.or
        local.set 12
        local.get 0
        block (result i32)  ;; label = @3
          local.get 5
          i64.load offset=8 align=4
          local.tee 13
          i64.eqz
          if  ;; label = @4
            local.get 12
            local.set 13
            i64.const 0
            local.set 12
            i32.const -65
            br 1 (;@3;)
          end
          i32.const -1
          local.get 13
          i64.clz
          local.tee 14
          i64.eqz
          br_if 0 (;@3;)
          drop
          local.get 13
          local.get 14
          i64.shl
          local.get 12
          i64.const 1
          i64.shr_u
          local.get 14
          i64.const -1
          i64.xor
          i64.shr_u
          i64.or
          local.set 13
          local.get 12
          local.get 14
          i64.shl
          local.set 12
          local.get 14
          i32.wrap_i64
          i32.const -1
          i32.xor
        end
        local.get 7
        i32.const 5
        i32.shl
        i32.add
        i32.store
        local.get 13
        local.get 12
        i64.const 0
        i64.ne
        i64.extend_i32_u
        i64.or
      else
        local.get 10
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.get 9
        i32.xor
        local.tee 4
        local.get 3
        i32.add
        local.tee 2
        local.get 4
        i32.lt_u
        local.set 3
        local.get 1
        i32.const 1
        i32.add
        local.set 1
        local.get 2
        local.get 6
        i32.or
        local.set 6
        br 1 (;@1;)
      end
    end)
  ;; Function 706
  (func $fn_706 (type 17) (param i32 i64 i32) (result i64)
    (local i64 i64 i32 i32 i32 i32 i32)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=12
      local.set 2
      local.get 5
      i64.load offset=16 align=4
      local.set 3
      local.get 5
      i32.load offset=24
      local.set 6
      local.get 5
      i32.load offset=28
      local.set 8
      local.get 5
      i32.load offset=32
      local.set 9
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
        local.tee 8
        global.set 0
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                loop  ;; label = @7
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i64.const 32
                      i64.shr_u
                      i32.wrap_i64
                      local.tee 6
                      i32.const 8
                      i32.sub
                      i32.const -17
                      i32.lt_u
                      local.set 9
                      i32.const 8
                      local.get 6
                      local.get 9
                      select
                      i32.const 9
                      i32.add
                      local.set 6
                      i64.const -42949672960
                      local.set 3
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          block  ;; label = @12
                            local.get 6
                            br_table 0 (;@12;) 7 (;@5;) 4 (;@8;) 4 (;@8;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 6 (;@6;) 3 (;@9;) 9 (;@3;) 2 (;@10;) 2 (;@10;) 10 (;@2;) 6 (;@6;) 6 (;@6;) 9 (;@3;) 0 (;@12;) 9 (;@3;) 6 (;@6;)
                          end
                          local.get 2
                          br_if 8 (;@3;)
                        end
                        global.get 1
                        i32.eqz
                        local.get 7
                        i32.eqz
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 1
                          call $fn_20
                          i32.const 0
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        local.get 7
                        i32.const 1
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          i32.const 10009
                          i32.const 0
                          call $fn_23
                          i32.const 1
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        br_if 6 (;@4;)
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i64.const 4294967295
                        i64.and
                        local.set 3
                        br 8 (;@2;)
                      end
                    end
                    local.get 3
                    i64.const 25769803776
                    global.get 1
                    select
                    local.set 3
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      i32.const 1
                      call $fn_182
                      i32.const 2
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i64.const -4294967296
                      i64.and
                      i64.const 25769803776
                      i64.ne
                      local.tee 6
                      br_if 2 (;@7;)
                      br 7 (;@2;)
                    end
                  end
                end
                local.get 2
                local.get 8
                i32.const 8
                i32.add
                global.get 1
                select
                local.set 2
                global.get 1
                i32.eqz
                local.get 7
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  local.get 1
                  call $fn_226
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  call $fn_20
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 8
                  local.get 2
                  call $fn_277
                  local.tee 6
                  local.get 2
                  i32.add
                  local.tee 9
                  i32.store offset=12
                  local.get 8
                  i32.load offset=8
                  local.get 6
                  i32.eq
                  local.set 6
                  i64.const 0
                  local.set 3
                end
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    br_if 1 (;@7;)
                    local.get 8
                    i32.const 12
                    i32.add
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 9
                    local.get 6
                    i32.const 0
                    i32.const 4
                    call $fn_328
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i64.const -4294967296
                    i64.and
                    local.tee 1
                    i64.const 25769803776
                    i64.eq
                    br_if 1 (;@7;)
                    local.get 8
                    i32.load offset=12
                    local.tee 6
                    call $fn_277
                    local.set 9
                    local.get 8
                    i32.load offset=8
                    local.get 6
                    local.get 9
                    i32.add
                    local.get 2
                    i32.sub
                    i32.eq
                    br_if 1 (;@7;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    call $fn_20
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  local.get 3
                  i64.const -42949672960
                  global.get 1
                  select
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  call $fn_82
                  i32.const 7
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 8
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_20
                i32.const 8
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 10041
              i32.const 0
              call $fn_23
              i32.const 10
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i64.const 25769803776
            local.set 3
            br 2 (;@2;)
          end
        end
        local.get 3
        local.get 1
        global.get 1
        select
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 16
        i32.add
        global.set 0
        local.get 3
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
    i64.store offset=16 align=4
    local.get 5
    local.get 6
    i32.store offset=24
    local.get 5
    local.get 8
    i32.store offset=28
    local.get 5
    local.get 9
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 707
  (func $fn_707 (type 47) (param i32 f64) (result i32)
    (local i32 i32 i32 i32 i32 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    i32.const 2
    local.set 2
    local.get 1
    i64.reinterpret_f64
    local.tee 7
    i64.const 4503599627370495
    i64.and
    local.set 8
    local.get 7
    i64.const 63
    i64.shr_u
    i32.wrap_i64
    local.set 3
    block  ;; label = @1
      local.get 7
      i64.const 52
      i64.shr_u
      i32.wrap_i64
      i32.const 2047
      i32.and
      local.tee 5
      i32.const 2047
      i32.eq
      if  ;; label = @2
        local.get 8
        i64.const 0
        i64.ne
        br_if 1 (;@1;)
        local.get 3
        i32.const 1
        i32.shl
        i32.const 1
        i32.sub
        local.set 2
        br 1 (;@1;)
      end
      local.get 0
      i32.const 4
      i32.add
      local.get 0
      i32.load offset=4
      local.tee 6
      i32.const 2
      i32.shl
      i32.add
      i32.load
      i32.const 31
      i32.shr_u
      local.set 2
      block  ;; label = @2
        local.get 8
        i64.const 0
        i64.ne
        local.get 5
        i32.or
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.const 1
          i32.eq
          if  ;; label = @4
            local.get 0
            i32.load offset=8
            i32.eqz
            br_if 2 (;@2;)
          end
          i32.const 1
          local.get 2
          i32.const 1
          i32.shl
          i32.sub
          local.set 2
          br 2 (;@1;)
        end
        block  ;; label = @3
          local.get 6
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=8
          br_if 0 (;@3;)
          local.get 3
          i32.const 1
          i32.shl
          i32.const 1
          i32.sub
          local.set 2
          br 2 (;@1;)
        end
        local.get 2
        local.get 3
        i32.ne
        if  ;; label = @3
          i32.const 1
          local.get 2
          i32.const 1
          i32.shl
          i32.sub
          local.set 2
          br 2 (;@1;)
        end
        local.get 4
        i32.const 12
        i32.add
        local.get 0
        call $fn_705
        local.set 7
        local.get 4
        i32.load offset=12
        local.tee 0
        local.get 5
        i32.const 1023
        i32.sub
        local.tee 2
        i32.ne
        if  ;; label = @3
          i32.const -1
          i32.const 1
          local.get 0
          local.get 2
          i32.lt_s
          select
          local.set 2
          br 2 (;@1;)
        end
        local.get 8
        i64.const 11
        i64.shl
        i64.const -9223372036854775808
        i64.or
        local.tee 8
        local.get 7
        i64.gt_u
        if  ;; label = @3
          local.get 3
          i32.const 1
          i32.shl
          i32.const 1
          i32.sub
          local.set 2
          br 2 (;@1;)
        end
        local.get 7
        local.get 8
        i64.le_u
        br_if 0 (;@2;)
        i32.const 1
        local.get 3
        i32.const 1
        i32.shl
        i32.sub
        local.set 2
        br 1 (;@1;)
      end
      i32.const 0
      local.set 2
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 2)
  ;; Function 708
  (func $fn_708 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.set 2
    loop  ;; label = @1
      local.get 2
      local.get 3
      i32.eq
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 1
      local.get 3
      i32.add
      local.set 4
      local.get 3
      i32.const 1
      i32.shl
      local.set 5
      local.get 3
      i32.const 1
      i32.add
      local.set 3
      local.get 0
      local.get 5
      i32.add
      i32.load16_u
      local.get 4
      i32.load8_u
      i32.sub
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
    end
    local.get 4)
  ;; Function 709
  (func $fn_709 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 0
    i32.const 4
    i32.add
    local.get 0
    i32.load offset=4
    local.tee 2
    i32.const 2
    i32.shl
    i32.add
    i32.load
    i32.const 31
    i32.shr_u
    local.tee 3
    local.get 1
    i32.const 4
    i32.add
    local.get 1
    i32.load offset=4
    local.tee 4
    i32.const 2
    i32.shl
    i32.add
    i32.load
    i32.const 31
    i32.shr_u
    i32.ne
    if  ;; label = @1
      i32.const 1
      local.get 3
      i32.const 1
      i32.shl
      i32.sub
      return
    end
    block (result i32)  ;; label = @1
      local.get 2
      local.get 4
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 8
        i32.add
        local.set 3
        local.get 0
        i32.const 8
        i32.add
        local.set 0
        loop  ;; label = @3
          i32.const 0
          local.get 2
          i32.const 1
          i32.sub
          local.tee 2
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          drop
          local.get 0
          local.get 2
          i32.const 2
          i32.shl
          local.tee 1
          i32.add
          i32.load
          local.tee 4
          local.get 1
          local.get 3
          i32.add
          i32.load
          local.tee 1
          i32.eq
          br_if 0 (;@3;)
        end
        i32.const -1
        i32.const 1
        local.get 1
        local.get 4
        i32.gt_u
        select
        return
      end
      local.get 3
      i32.const 1
      i32.shl
      local.set 0
      local.get 2
      local.get 4
      i32.lt_u
      if  ;; label = @2
        local.get 0
        i32.const 1
        i32.sub
        return
      end
      i32.const 1
      local.get 0
      i32.sub
    end)
  ;; Function 710
  (func $fn_710 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.load offset=4
    i32.const 2147483647
    i32.and
    local.tee 2
    local.get 1
    i32.load offset=4
    i32.const 2147483647
    i32.and
    i32.ne
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 1
    i32.eq
    if  ;; label = @1
      i32.const 1
      return
    end
    local.get 0
    i32.const 0
    local.get 1
    i32.const 0
    local.get 2
    call $fn_411
    i32.eqz)
  ;; Function 711
  (func $fn_711 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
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
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 5
      local.get 4
      i32.load offset=20
      local.set 6
      local.get 4
      i32.load offset=24
      local.set 7
      local.get 4
      i32.load offset=28
      local.set 8
      local.get 4
      i32.load offset=32
      local.set 9
      local.get 4
      i32.load offset=4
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
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load
        local.tee 7
        i32.load offset=28
        i32.const 3
        i32.mul
        i32.const 2
        i32.div_s
        local.tee 5
        local.get 3
        i32.lt_s
        local.set 6
        local.get 3
        local.get 5
        local.get 6
        select
        local.set 8
      end
      block  ;; label = @2
        local.get 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            i32.const 3
            i32.shl
            local.set 5
            local.get 2
            i32.load offset=24
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 10
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            local.get 5
            call $fn_181
            i32.const 0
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
            local.get 3
            i32.eqz
            local.tee 5
            br_if 2 (;@2;)
            local.get 2
            local.get 3
            i32.store offset=24
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          i32.load offset=24
          i32.const 1
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 3
            local.set 2
            local.get 3
            i32.const 1
            i32.shl
            local.set 3
            local.get 2
            local.get 8
            i32.lt_u
            local.tee 5
            br_if 0 (;@4;)
          end
          local.get 2
          i32.const 2
          i32.shl
          local.tee 6
          local.get 8
          i32.const 3
          i32.shl
          i32.add
          i32.const 48
          i32.add
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 10
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          call $fn_40
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 9
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 9
          i32.eqz
          br_if 1 (;@2;)
          local.get 7
          i32.load offset=8
          local.tee 3
          local.get 7
          i32.load offset=12
          local.tee 5
          i32.store offset=4
          local.get 5
          local.get 3
          i32.store
          local.get 7
          i64.const 0
          i64.store offset=8 align=4
          local.get 6
          local.get 9
          i32.add
          local.set 5
          local.get 7
          i32.load offset=32
          i32.const 3
          i32.shl
          i32.const 48
          i32.add
          local.tee 3
          if  ;; label = @4
            local.get 5
            local.get 7
            local.get 3
            memory.copy
          end
          local.get 0
          i32.load offset=16
          local.tee 3
          i32.load offset=80
          local.tee 4
          local.get 5
          i32.const 8
          i32.add
          local.tee 11
          i32.store offset=4
          local.get 5
          local.get 3
          i32.const 80
          i32.add
          i32.store offset=12
          local.get 5
          local.get 4
          i32.store offset=8
          local.get 3
          local.get 11
          i32.store offset=80
          block  ;; label = @4
            local.get 5
            i32.load offset=24
            i32.const 1
            i32.add
            local.get 2
            i32.ne
            if  ;; label = @5
              local.get 5
              local.get 2
              i32.const 1
              i32.sub
              local.tee 4
              i32.store offset=24
              i32.const 0
              local.set 3
              local.get 6
              if  ;; label = @6
                local.get 9
                i32.const 0
                local.get 6
                memory.fill
              end
              local.get 5
              i32.const 48
              i32.add
              local.set 2
              loop  ;; label = @6
                local.get 5
                i32.load offset=32
                local.get 3
                i32.le_u
                br_if 2 (;@4;)
                block  ;; label = @7
                  local.get 2
                  i32.load offset=4
                  local.tee 6
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    br 1 (;@7;)
                  end
                  local.get 2
                  local.get 2
                  i32.load
                  i32.const -67108864
                  i32.and
                  local.get 4
                  local.get 6
                  i32.and
                  i32.const -1
                  i32.xor
                  i32.const 2
                  i32.shl
                  local.get 5
                  i32.add
                  local.tee 6
                  i32.load
                  i32.const 67108863
                  i32.and
                  i32.or
                  i32.store
                  local.get 6
                  local.get 3
                  i32.const 1
                  i32.add
                  local.tee 3
                  i32.store
                end
                local.get 2
                i32.const 8
                i32.add
                local.set 2
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 6
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            local.get 7
            local.get 2
            i32.const 2
            i32.shl
            i32.sub
            local.get 6
            memory.copy
          end
          local.get 0
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 2
          local.get 7
          local.get 7
          i32.load offset=24
          i32.const -1
          i32.xor
          i32.const 2
          i32.shl
          i32.add
          local.set 3
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 10
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 0
          call_indirect (type 0)
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 5
          i32.store
          local.get 5
          local.get 8
          i32.store offset=28
          i32.const 0
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const -1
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    local.get 4
    local.get 6
    i32.store offset=20
    local.get 4
    local.get 7
    i32.store offset=24
    local.get 4
    local.get 8
    i32.store offset=28
    local.get 4
    local.get 9
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 712
  (func $fn_712 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i64)
    block  ;; label = @1
      local.get 1
      i32.load offset=4
      local.tee 2
      i32.const 2147483647
      i32.and
      local.tee 5
      i32.const 11
      i32.sub
      i32.const -10
      i32.lt_u
      br_if 0 (;@1;)
      local.get 1
      i32.const 16
      i32.add
      local.set 3
      block (result i32)  ;; label = @2
        local.get 2
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 3
          i32.load16_u
          br 1 (;@2;)
        end
        local.get 3
        i32.load8_u
      end
      local.tee 1
      i32.const 48
      i32.sub
      local.tee 4
      i32.const 9
      i32.gt_u
      br_if 0 (;@1;)
      block (result i32)  ;; label = @2
        block  ;; label = @3
          local.get 1
          i32.const 48
          i32.ne
          if  ;; label = @4
            i32.const 1
            local.set 1
            local.get 2
            i32.const 0
            i32.ge_s
            local.set 6
            loop  ;; label = @5
              local.get 1
              local.get 5
              i32.eq
              br_if 2 (;@3;)
              block (result i32)  ;; label = @6
                local.get 6
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  local.get 1
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  br 1 (;@6;)
                end
                local.get 1
                local.get 3
                i32.add
                i32.load8_u
              end
              i32.const 48
              i32.sub
              local.tee 2
              i32.const 9
              i32.gt_u
              br_if 4 (;@1;)
              local.get 1
              i32.const 1
              i32.add
              local.set 1
              local.get 2
              i64.extend_i32_u
              local.get 4
              i64.extend_i32_u
              i64.const 10
              i64.mul
              i64.add
              local.tee 7
              i32.wrap_i64
              local.set 4
              local.get 7
              i64.const 4294967296
              i64.lt_u
              br_if 0 (;@5;)
            end
            br 3 (;@1;)
          end
          i32.const 0
          local.tee 4
          local.get 5
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          drop
        end
        local.get 0
        local.get 4
        i32.store
        i32.const 1
      end
      return
    end
    i32.const 0)
  ;; Function 713
  (func $fn_713 (type 53) (param i32 i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i32)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=4
      local.set 1
      local.get 5
      i64.load offset=8 align=4
      local.set 2
      local.get 5
      i64.load offset=16 align=4
      local.set 3
      local.get 5
      i32.load offset=24
      local.set 4
      local.get 5
      i32.load offset=28
      local.set 5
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
        i32.const 32
        i32.sub
        local.tee 5
        global.set 0
        local.get 3
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 4
        i32.const 8
        i32.sub
        i32.const -17
        i32.lt_u
        local.set 6
        i32.const 8
        local.get 4
        local.get 6
        select
        local.set 4
        local.get 2
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 6
        i32.const 8
        i32.sub
        i32.const -17
        i32.lt_u
        local.set 8
        i32.const 8
        local.get 6
        local.get 8
        select
        local.tee 6
        i32.const 7
        i32.sub
        local.set 8
      end
      block (result i32)  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 8
                            br_table 1 (;@11;) 2 (;@10;) 0 (;@12;)
                          end
                          local.get 6
                          br_if 2 (;@9;)
                        end
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 4
                            i32.const 7
                            i32.sub
                            br_table 1 (;@11;) 4 (;@8;) 0 (;@12;)
                          end
                          local.get 4
                          br_if 6 (;@5;)
                        end
                        local.get 2
                        i32.wrap_i64
                        local.tee 0
                        local.get 3
                        i32.wrap_i64
                        local.tee 4
                        i32.gt_s
                        local.get 0
                        local.get 4
                        i32.lt_s
                        local.tee 0
                        i32.sub
                        local.set 4
                        br 7 (;@3;)
                      end
                      local.get 5
                      local.get 3
                      call $fn_410
                      local.get 2
                      i64.const 9221120279990763520
                      i64.add
                      f64.reinterpret_i64
                      call $fn_707
                      local.tee 4
                      i32.const 2
                      i32.eq
                      br_if 2 (;@7;)
                      i32.const 0
                      local.get 4
                      i32.sub
                      local.set 4
                      br 5 (;@4;)
                    end
                    local.get 4
                    i32.const 8
                    i32.ne
                    local.tee 4
                    br_if 3 (;@5;)
                  end
                  local.get 5
                  i32.const 16
                  i32.add
                  local.get 2
                  call $fn_410
                  local.get 3
                  i64.const 9221120279990763520
                  i64.add
                  f64.reinterpret_i64
                  call $fn_707
                  local.tee 4
                  i32.const 2
                  i32.ne
                  br_if 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_20
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                call $fn_20
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              i32.const 0
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.const 16
              i32.add
              local.get 2
              call $fn_410
              local.get 5
              local.get 3
              call $fn_410
              call $fn_709
              local.set 4
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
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
          local.get 7
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            call $fn_20
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 0
        else
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      i32.const 161
                      i32.sub
                      br_table 5 (;@4;) 0 (;@9;) 1 (;@8;) 2 (;@7;) 4 (;@5;) 4 (;@5;) 3 (;@6;) 4 (;@5;)
                    end
                    local.get 4
                    i32.const 0
                    i32.le_s
                    br 6 (;@2;)
                  end
                  local.get 4
                  i32.const 0
                  i32.gt_s
                  br 5 (;@2;)
                end
                local.get 4
                i32.const -1
                i32.xor
                i32.const 31
                i32.shr_u
                br 4 (;@2;)
              end
              local.get 4
              i32.eqz
              br 3 (;@2;)
            end
            call $fn_47
            unreachable
          end
          local.get 4
          i32.const 31
          i32.shr_u
        end
      end
      local.set 0
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 32
        i32.add
        global.set 0
        local.get 0
        return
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
    i32.store offset=4
    local.get 6
    local.get 2
    i64.store offset=8 align=4
    local.get 6
    local.get 3
    i64.store offset=16 align=4
    local.get 6
    local.get 4
    i32.store offset=24
    local.get 6
    local.get 5
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i32.const 0)
  ;; Function 714
  (func $fn_714 (type 98) (param i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 976
    i32.sub
    local.tee 4
    global.set 0
    local.get 1
    i32.wrap_i64
    i32.load offset=4
    local.tee 3
    i32.const 2147483647
    i32.and
    local.get 3
    local.get 1
    i64.const -4294967296
    i64.and
    i64.const -30064771072
    i64.eq
    select
    local.set 7
    local.get 0
    i32.wrap_i64
    i32.load offset=4
    local.tee 3
    i32.const 2147483647
    i32.and
    local.get 3
    local.get 0
    i64.const -4294967296
    i64.and
    i64.const -30064771072
    i64.eq
    select
    local.set 8
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        i32.const 1
        local.set 5
        local.get 7
        local.get 8
        i32.ne
        br_if 1 (;@1;)
      end
      local.get 4
      local.get 0
      i64.store offset=488
      local.get 4
      i32.const 1
      i32.store offset=968
      local.get 4
      i32.const 1
      i32.store offset=480
      local.get 4
      local.get 1
      i64.store
      local.get 8
      local.get 7
      local.get 7
      local.get 8
      i32.gt_u
      local.tee 13
      select
      local.set 2
      i32.const 0
      local.set 3
      local.get 4
      i32.const 488
      i32.add
      call $fn_515
      local.set 10
      loop  ;; label = @2
        local.get 4
        call $fn_515
        local.set 11
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 10
            local.get 3
            local.get 11
            local.get 9
            local.get 10
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.tee 14
            local.get 3
            i32.sub
            local.tee 5
            local.get 11
            i32.load offset=4
            i32.const 2147483647
            i32.and
            local.tee 12
            local.get 9
            i32.sub
            local.tee 6
            local.get 5
            local.get 6
            i32.lt_u
            select
            local.tee 5
            local.get 2
            local.get 2
            local.get 5
            i32.gt_u
            select
            local.tee 6
            call $fn_411
            local.tee 5
            br_if 3 (;@1;)
            local.get 14
            local.get 3
            local.get 6
            i32.add
            local.tee 3
            i32.le_u
            if  ;; label = @5
              local.get 4
              i32.const 488
              i32.add
              call $fn_515
              local.set 10
              local.get 11
              i32.load offset=4
              i32.const 2147483647
              i32.and
              local.set 12
              i32.const 0
              local.set 3
            end
            local.get 2
            local.get 6
            i32.sub
            local.set 2
            local.get 12
            local.get 6
            local.get 9
            i32.add
            local.tee 9
            i32.gt_u
            br_if 1 (;@3;)
            br 2 (;@2;)
          end
        end
      end
      local.get 7
      local.get 8
      i32.lt_u
      local.get 13
      i32.sub
      local.set 5
    end
    local.get 4
    i32.const 976
    i32.add
    global.set 0
    local.get 5)
  ;; Function 715
  (func $fn_715 (type 40) (param i32 i32 i32 i32 i32)
    (local i32 i32)
    i32.const 32
    local.get 3
    i32.sub
    local.set 5
    loop  ;; label = @1
      local.get 2
      i32.const 0
      i32.le_s
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 1
        i32.sub
        local.tee 2
        i32.const 2
        i32.shl
        local.tee 6
        i32.add
        local.get 4
        local.get 5
        i32.shl
        local.get 1
        local.get 6
        i32.add
        i32.load
        local.tee 4
        local.get 3
        i32.shr_u
        i32.or
        i32.store
        br 1 (;@1;)
      end
    end)
  ;; Function 716
  (func $fn_716 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i32.load offset=16
      local.set 5
      local.get 3
      i32.load offset=20
      local.set 6
      local.get 3
      i32.load offset=24
      local.set 7
      local.get 3
      i32.load offset=28
      local.set 8
      local.get 3
      i32.load offset=4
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
        local.get 1
        i32.load offset=4
        local.tee 4
        i32.const 1
        i32.ne
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=8
          local.tee 5
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 0
          call $fn_216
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
          local.get 0
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 2
        i32.const 5
        i32.shr_u
        local.tee 5
        i32.add
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 9
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 4
        call $fn_90
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.eqz
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 1
        i32.const 4
        i32.add
        local.set 8
        local.get 2
        i32.const 31
        i32.and
        local.set 6
        local.get 4
        i32.const 8
        i32.add
        local.set 7
        i32.const 0
        local.set 2
        loop  ;; label = @3
          local.get 2
          local.get 5
          i32.ne
          if  ;; label = @4
            local.get 7
            local.get 2
            i32.const 2
            i32.shl
            i32.add
            i32.const 0
            i32.store
            local.get 2
            i32.const 1
            i32.add
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 6
        i32.eqz
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          if  ;; label = @4
            local.get 1
            i32.const 8
            i32.add
            local.set 0
            local.get 7
            local.get 5
            i32.const 2
            i32.shl
            i32.add
            local.set 1
            i32.const 0
            local.set 2
            loop  ;; label = @5
              local.get 8
              i32.load
              local.get 2
              i32.le_u
              br_if 3 (;@2;)
              local.get 2
              i32.const 2
              i32.shl
              local.tee 5
              local.get 1
              i32.add
              local.get 0
              local.get 5
              i32.add
              i32.load
              i32.store
              local.get 2
              i32.const 1
              i32.add
              local.set 2
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 7
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 1
          i32.const 8
          i32.add
          local.get 1
          i32.load offset=4
          local.get 6
          call $fn_513
          local.set 2
          local.get 2
          i32.const -1
          local.get 6
          i32.shl
          local.get 8
          local.get 1
          i32.load offset=4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.const 31
          i32.shr_s
          i32.and
          i32.or
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 9
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
          local.get 1
          call $fn_756
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 5
    i32.store offset=16
    local.get 3
    local.get 6
    i32.store offset=20
    local.get 3
    local.get 7
    i32.store offset=24
    local.get 3
    local.get 8
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i32.const 0)
  ;; Function 717
  (func $fn_717 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 88
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 5
      local.get 4
      i32.load offset=20
      local.set 6
      local.get 4
      i32.load offset=24
      local.set 7
      local.get 4
      i32.load offset=28
      local.set 9
      local.get 4
      i32.load offset=32
      local.set 10
      local.get 4
      i32.load offset=36
      local.set 11
      local.get 4
      i32.load offset=40
      local.set 12
      local.get 4
      i32.load offset=44
      local.set 8
      local.get 4
      i32.load offset=48
      local.set 14
      local.get 4
      i32.load offset=52
      local.set 15
      local.get 4
      i32.load offset=56
      local.set 16
      local.get 4
      i32.load offset=60
      local.set 18
      local.get 4
      i32.load offset=64
      local.set 19
      local.get 4
      i32.load offset=68
      local.set 20
      local.get 4
      i32.load offset=72
      local.set 21
      local.get 4
      i32.load offset=76
      local.set 23
      local.get 4
      i32.load offset=80
      local.set 24
      local.get 4
      i32.load offset=84
      local.set 25
      local.get 4
      i32.load offset=4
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
        local.set 13
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 20
        global.set 0
        local.get 2
        i32.load offset=4
        local.tee 7
        i32.const 1
        i32.ne
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            br_if 1 (;@3;)
            local.get 2
            i32.load offset=8
            local.tee 5
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 13
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 10641
            i32.const 0
            call $fn_51
            i32.const 0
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
          local.get 1
          i32.const 4
          i32.add
          local.get 1
          i32.load offset=4
          local.tee 6
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 23
          local.get 2
          i32.const 4
          i32.add
          local.tee 14
          local.get 7
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.set 25
          local.get 6
          i32.const 2
          i32.add
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 13
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_90
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 15
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 15
          i32.eqz
          br_if 1 (;@2;)
          local.get 1
          i32.const 8
          i32.add
          local.set 18
          local.get 15
          i32.const 8
          i32.add
          local.set 9
          block  ;; label = @4
            local.get 23
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 9
              local.get 18
              local.get 6
              call $fn_407
              br 1 (;@4;)
            end
            local.get 6
            i32.const 2
            i32.shl
            local.tee 10
            i32.eqz
            br_if 0 (;@4;)
            local.get 9
            local.get 18
            local.get 10
            memory.copy
          end
          i32.const 1
          local.get 6
          local.get 6
          i32.const 0
          i32.gt_s
          select
          local.set 5
          local.get 15
          i32.const 4
          i32.add
          local.set 10
        end
        loop  ;; label = @3
          block  ;; label = @4
            local.get 14
            local.get 6
            i32.const 2
            i32.ge_s
            global.get 1
            select
            local.set 14
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 14
                if  ;; label = @7
                  local.get 10
                  local.get 6
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  i32.eqz
                  local.tee 14
                  br_if 2 (;@5;)
                  local.get 6
                  local.set 5
                end
                local.get 7
                i32.const 2
                i32.shl
                local.set 10
              end
              global.get 1
              i32.eqz
              local.get 13
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 10
                call $fn_40
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 11
              end
              local.get 14
              local.get 11
              i32.eqz
              global.get 1
              select
              local.tee 14
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load offset=16
                  local.tee 0
                  i32.const 16
                  i32.add
                  local.set 1
                  local.get 0
                  i32.load offset=4
                  local.set 0
                end
                global.get 1
                i32.eqz
                local.get 13
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 1
                  local.get 15
                  local.get 0
                  call_indirect (type 0)
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.const 8
                i32.add
                local.set 2
                block  ;; label = @7
                  local.get 25
                  i32.const 0
                  i32.lt_s
                  local.tee 14
                  if  ;; label = @8
                    local.get 11
                    local.get 2
                    local.get 7
                    call $fn_407
                    br 1 (;@7;)
                  end
                  local.get 10
                  i32.eqz
                  local.tee 14
                  br_if 0 (;@7;)
                  local.get 11
                  local.get 2
                  local.get 10
                  memory.copy
                end
                i32.const 1
                local.get 7
                local.get 7
                i32.const 0
                i32.gt_s
                local.tee 2
                select
                local.set 12
              end
              loop  ;; label = @6
                local.get 2
                local.get 7
                i32.const 2
                i32.ge_s
                global.get 1
                select
                local.set 2
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    if  ;; label = @9
                      local.get 11
                      local.get 7
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const 4
                      i32.sub
                      i32.load
                      i32.eqz
                      local.tee 2
                      br_if 2 (;@7;)
                      local.get 7
                      local.set 12
                    end
                    local.get 5
                    local.get 12
                    i32.lt_s
                    local.set 2
                  end
                  local.get 2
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
                      local.tee 2
                      i32.const 16
                      i32.add
                      local.set 5
                      local.get 2
                      i32.load offset=4
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    local.get 13
                    i32.const 4
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      local.get 15
                      local.get 2
                      call_indirect (type 0)
                      i32.const 4
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=16
                      local.tee 2
                      i32.const 16
                      i32.add
                      local.set 5
                      local.get 2
                      i32.load offset=4
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    local.get 13
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 5
                      local.get 11
                      local.get 2
                      call_indirect (type 0)
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    local.get 3
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i32.load offset=4
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      local.get 13
                      i32.const 6
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        call $fn_90
                        i32.const 6
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 0
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.eqz
                        br_if 8 (;@2;)
                        local.get 1
                        i32.load offset=4
                        i32.const 2
                        i32.shl
                        local.tee 1
                        i32.eqz
                        br_if 6 (;@4;)
                        local.get 0
                        i32.const 8
                        i32.add
                        local.get 18
                        local.get 1
                        memory.copy
                        br 6 (;@4;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 13
                    i32.const 7
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 0
                      call $fn_216
                      i32.const 7
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    br_if 6 (;@2;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 11
                      local.get 12
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const 4
                      i32.sub
                      i32.load
                      i32.clz
                      local.tee 21
                      i32.eqz
                      br_if 0 (;@9;)
                      local.get 11
                      local.get 11
                      local.get 12
                      local.get 21
                      call $fn_513
                      drop
                      local.get 9
                      local.get 9
                      local.get 5
                      local.get 21
                      call $fn_513
                      local.tee 1
                      i32.eqz
                      local.tee 2
                      br_if 0 (;@9;)
                      local.get 9
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      local.tee 2
                      local.get 1
                      i32.store
                      local.get 5
                      i32.const 1
                      i32.add
                      local.set 5
                    end
                    local.get 5
                    local.get 12
                    i32.sub
                    local.tee 10
                    i32.const 2
                    i32.add
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 13
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_90
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 19
                  end
                  local.get 1
                  local.get 19
                  i32.eqz
                  global.get 1
                  select
                  local.tee 1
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
                      local.tee 1
                      i32.const 16
                      i32.add
                      local.set 2
                      local.get 1
                      i32.load offset=4
                      local.set 1
                    end
                    global.get 1
                    i32.eqz
                    local.get 13
                    i32.const 9
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 2
                      local.get 15
                      local.get 1
                      call_indirect (type 0)
                      i32.const 9
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      i32.load offset=16
                      local.tee 0
                      i32.const 16
                      i32.add
                      local.set 1
                      local.get 0
                      i32.load offset=4
                      local.set 0
                    end
                    global.get 1
                    i32.eqz
                    local.get 13
                    i32.const 10
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 1
                      local.get 11
                      local.get 0
                      call_indirect (type 0)
                      i32.const 10
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    br_if 6 (;@2;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 19
                    i32.const 8
                    i32.add
                    local.set 16
                    local.get 11
                    local.get 12
                    i32.const 1
                    i32.sub
                    local.tee 6
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    local.set 17
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 12
                        i32.const 1
                        i32.eq
                        if  ;; label = @11
                          local.get 5
                          i32.const 2
                          i32.le_u
                          if  ;; label = @12
                            local.get 17
                            i64.extend_i32_u
                            local.set 27
                            i32.const 0
                            local.set 6
                            loop  ;; label = @13
                              local.get 5
                              i32.const 0
                              i32.le_s
                              br_if 3 (;@10;)
                              local.get 16
                              local.get 5
                              i32.const 1
                              i32.sub
                              local.tee 5
                              i32.const 2
                              i32.shl
                              local.tee 1
                              i32.add
                              local.tee 7
                              local.get 1
                              local.get 9
                              i32.add
                              i32.load
                              local.tee 2
                              i64.extend_i32_u
                              local.get 6
                              i64.extend_i32_u
                              i64.const 32
                              i64.shl
                              i64.or
                              local.get 27
                              i64.div_u
                              i32.wrap_i64
                              local.tee 1
                              i32.store
                              local.get 2
                              local.get 1
                              local.get 17
                              i32.mul
                              i32.sub
                              local.set 6
                              br 0 (;@13;)
                            end
                            unreachable
                          end
                          local.get 17
                          i32.const -1
                          i32.xor
                          i64.extend_i32_u
                          i64.const 32
                          i64.shl
                          i64.const 4294967295
                          i64.or
                          local.get 17
                          i64.extend_i32_u
                          i64.div_u
                          i32.wrap_i64
                          local.set 2
                          i32.const 0
                          local.set 6
                          loop  ;; label = @12
                            local.get 5
                            i32.const 1
                            i32.sub
                            local.tee 5
                            i32.const 0
                            i32.lt_s
                            br_if 2 (;@10;)
                            local.get 16
                            local.get 5
                            i32.const 2
                            i32.shl
                            local.tee 1
                            i32.add
                            local.tee 14
                            local.get 20
                            i32.const 12
                            i32.add
                            local.tee 7
                            local.get 6
                            local.get 1
                            local.get 9
                            i32.add
                            i32.load
                            local.get 17
                            local.get 2
                            call $fn_704
                            i32.store
                            local.get 20
                            i32.load offset=12
                            local.set 6
                            br 0 (;@12;)
                          end
                          unreachable
                        end
                        local.get 10
                        i32.const 3
                        i32.ge_u
                        if  ;; label = @11
                          local.get 17
                          i32.const -1
                          i32.xor
                          i64.extend_i32_u
                          i64.const 32
                          i64.shl
                          i64.const 4294967295
                          i64.or
                          local.get 17
                          i64.extend_i32_u
                          i64.div_u
                          i32.wrap_i64
                          local.set 24
                        end
                        local.get 9
                        local.get 10
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 8
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              loop  ;; label = @14
                                local.get 6
                                i32.const 0
                                i32.lt_s
                                br_if 1 (;@13;)
                                local.get 6
                                i32.const 2
                                i32.shl
                                local.set 1
                                local.get 6
                                i32.const 1
                                i32.sub
                                local.set 6
                                local.get 1
                                local.get 8
                                i32.add
                                i32.load
                                local.set 2
                                local.get 2
                                local.get 1
                                local.get 11
                                i32.add
                                i32.load
                                local.tee 1
                                i32.eq
                                local.tee 5
                                br_if 0 (;@14;)
                              end
                              local.get 16
                              local.get 10
                              i32.const 2
                              i32.shl
                              i32.add
                              local.tee 5
                              local.get 1
                              local.get 2
                              i32.le_u
                              local.tee 1
                              i32.store
                              local.get 1
                              br_if 1 (;@12;)
                              br 2 (;@11;)
                            end
                            local.get 16
                            local.get 10
                            i32.const 2
                            i32.shl
                            i32.add
                            i32.const 1
                            i32.store
                          end
                          local.get 8
                          local.get 8
                          local.get 11
                          local.get 12
                          call $fn_512
                        end
                        local.get 9
                        local.get 12
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 18
                        local.get 17
                        i64.extend_i32_u
                        local.set 28
                        local.get 10
                        local.set 2
                        loop  ;; label = @11
                          local.get 2
                          i32.const 1
                          i32.sub
                          local.tee 2
                          i32.const 0
                          i32.lt_s
                          br_if 2 (;@9;)
                          block (result i32)  ;; label = @12
                            i32.const -1
                            local.get 17
                            local.get 2
                            i32.const 2
                            i32.shl
                            local.tee 26
                            local.get 18
                            i32.add
                            local.tee 22
                            i32.load
                            local.tee 1
                            i32.le_u
                            br_if 0 (;@12;)
                            drop
                            local.get 24
                            if  ;; label = @13
                              local.get 20
                              i32.const 8
                              i32.add
                              local.get 1
                              local.get 22
                              i32.const 4
                              i32.sub
                              i32.load
                              local.get 17
                              local.get 24
                              call $fn_704
                              br 1 (;@12;)
                            end
                            local.get 22
                            i32.const 4
                            i32.sub
                            i64.load32_u
                            local.get 1
                            i64.extend_i32_u
                            i64.const 32
                            i64.shl
                            i64.or
                            local.get 28
                            i64.div_u
                            i32.wrap_i64
                          end
                          local.set 14
                          local.get 9
                          local.get 26
                          i32.add
                          local.set 4
                          local.get 14
                          i64.extend_i32_u
                          local.set 29
                          i32.const 0
                          local.set 7
                          i32.const 0
                          local.set 6
                          loop  ;; label = @12
                            local.get 6
                            local.get 12
                            i32.ne
                            if  ;; label = @13
                              local.get 4
                              local.get 6
                              i32.const 2
                              i32.shl
                              local.tee 8
                              i32.add
                              local.tee 1
                              i64.load32_u
                              local.set 27
                              local.get 1
                              local.get 27
                              local.get 7
                              i64.extend_i32_u
                              local.get 29
                              local.get 8
                              local.get 11
                              i32.add
                              i64.load32_u
                              i64.mul
                              i64.add
                              i64.sub
                              local.tee 27
                              i64.store32
                              i32.const 0
                              local.get 27
                              i64.const 32
                              i64.shr_u
                              i32.wrap_i64
                              i32.sub
                              local.set 7
                              local.get 6
                              i32.const 1
                              i32.add
                              local.set 6
                              br 1 (;@12;)
                            end
                          end
                          local.get 22
                          local.get 22
                          i32.load
                          local.tee 1
                          local.get 7
                          i32.sub
                          local.tee 5
                          i32.store
                          local.get 1
                          local.get 7
                          i32.lt_u
                          if  ;; label = @12
                            loop  ;; label = @13
                              i32.const 0
                              local.set 6
                              i32.const 0
                              local.set 1
                              loop  ;; label = @14
                                local.get 6
                                local.get 12
                                i32.ne
                                local.tee 5
                                if  ;; label = @15
                                  local.get 4
                                  local.get 6
                                  i32.const 2
                                  i32.shl
                                  local.tee 8
                                  i32.add
                                  local.tee 5
                                  local.get 8
                                  local.get 11
                                  i32.add
                                  i32.load
                                  local.tee 8
                                  local.get 5
                                  i32.load
                                  i32.add
                                  local.tee 5
                                  local.get 1
                                  i32.add
                                  local.tee 1
                                  i32.store
                                  local.get 5
                                  local.get 8
                                  i32.lt_u
                                  local.tee 7
                                  local.get 1
                                  local.get 5
                                  i32.lt_u
                                  i32.or
                                  local.set 1
                                  local.get 6
                                  i32.const 1
                                  i32.add
                                  local.set 6
                                  br 1 (;@14;)
                                end
                              end
                              local.get 14
                              i32.const 1
                              i32.sub
                              local.set 14
                              local.get 1
                              i32.eqz
                              br_if 0 (;@13;)
                              local.get 22
                              local.get 22
                              i32.load
                              i32.const 1
                              i32.add
                              local.tee 1
                              i32.store
                              local.get 1
                              br_if 0 (;@13;)
                            end
                          end
                          local.get 16
                          local.get 26
                          i32.add
                          local.get 14
                          i32.store
                          br 0 (;@11;)
                        end
                        unreachable
                      end
                      local.get 9
                      local.get 6
                      i32.store
                    end
                    local.get 0
                    i32.load offset=16
                    local.tee 1
                    i32.const 16
                    i32.add
                    local.set 2
                    local.get 1
                    i32.load offset=4
                    local.set 1
                  end
                  global.get 1
                  i32.eqz
                  local.get 13
                  i32.const 11
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    local.get 11
                    local.get 1
                    call_indirect (type 0)
                    i32.const 11
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=16
                    local.tee 1
                    i32.const 16
                    i32.add
                    local.set 2
                    local.get 1
                    i32.load offset=4
                    local.set 1
                  end
                  local.get 3
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 13
                    i32.const 12
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 2
                      local.get 19
                      local.get 1
                      call_indirect (type 0)
                      i32.const 12
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 21
                      if  ;; label = @10
                        local.get 9
                        local.get 9
                        local.get 12
                        local.get 21
                        i32.const 0
                        call $fn_715
                      end
                      local.get 9
                      local.get 12
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const 0
                      i32.store
                      local.get 12
                      i32.const 1
                      i32.add
                      local.set 1
                      local.get 23
                      i32.const 0
                      i32.lt_s
                      local.tee 2
                      if  ;; label = @10
                        local.get 9
                        local.get 9
                        local.get 1
                        call $fn_407
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 13
                    i32.const 13
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 15
                      local.get 1
                      call $fn_755
                      i32.const 13
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 8
                    end
                    global.get 1
                    i32.eqz
                    br_if 6 (;@2;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 13
                  i32.const 14
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    local.get 15
                    local.get 1
                    call_indirect (type 0)
                    i32.const 14
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 16
                    local.get 10
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 0
                    i32.store offset=4
                    local.get 23
                    local.get 25
                    i32.xor
                    i32.const 0
                    i32.lt_s
                    local.tee 1
                    if  ;; label = @9
                      local.get 16
                      local.get 16
                      local.get 19
                      i32.load offset=4
                      local.tee 1
                      call $fn_407
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 13
                  i32.const 15
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 19
                    call $fn_252
                    i32.const 15
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 8
                  end
                  global.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.sub
                  local.set 7
                  br 1 (;@6;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.const 1
              i32.sub
              local.set 6
              br 2 (;@3;)
            end
          end
        end
        local.get 8
        local.get 0
        global.get 1
        select
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 20
        i32.const 16
        i32.add
        global.set 0
        local.get 8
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    local.get 4
    local.get 6
    i32.store offset=20
    local.get 4
    local.get 7
    i32.store offset=24
    local.get 4
    local.get 9
    i32.store offset=28
    local.get 4
    local.get 10
    i32.store offset=32
    local.get 4
    local.get 11
    i32.store offset=36
    local.get 4
    local.get 12
    i32.store offset=40
    local.get 4
    local.get 8
    i32.store offset=44
    local.get 4
    local.get 14
    i32.store offset=48
    local.get 4
    local.get 15
    i32.store offset=52
    local.get 4
    local.get 16
    i32.store offset=56
    local.get 4
    local.get 18
    i32.store offset=60
    local.get 4
    local.get 19
    i32.store offset=64
    local.get 4
    local.get 20
    i32.store offset=68
    local.get 4
    local.get 21
    i32.store offset=72
    local.get 4
    local.get 23
    i32.store offset=76
    local.get 4
    local.get 24
    i32.store offset=80
    local.get 4
    local.get 25
    i32.store offset=84
    global.get 2
    global.get 2
    i32.load
    i32.const 88
    i32.add
    i32.store
    i32.const 0)
  ;; Function 718
  (func $fn_718 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32 i32 f64 i64)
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
      i64.load offset=8 align=4
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 4
      local.get 3
      i32.load offset=4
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
      local.get 4
      local.get 1
      global.get 1
      select
      local.set 4
      block (result i32)  ;; label = @2
        block  ;; label = @3
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i64.const 32
              i64.shr_u
              i32.wrap_i64
              local.tee 1
              i32.const 8
              i32.sub
              i32.const -17
              i32.lt_u
              local.set 3
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    i32.const 8
                    local.get 1
                    local.get 3
                    select
                    local.tee 1
                    br_table 0 (;@8;) 0 (;@8;) 0 (;@8;) 0 (;@8;) 2 (;@6;) 2 (;@6;) 2 (;@6;) 2 (;@6;) 1 (;@7;) 2 (;@6;)
                  end
                  i32.const 0
                  local.set 1
                  local.get 2
                  i32.wrap_i64
                  local.tee 0
                  i32.const 0
                  i32.gt_s
                  local.set 3
                  local.get 0
                  i32.const 0
                  local.get 3
                  select
                  local.tee 0
                  i32.const 255
                  i32.ge_s
                  local.set 3
                  i32.const 255
                  local.get 0
                  local.get 3
                  select
                  br 5 (;@2;)
                end
                i32.const 0
                local.set 1
                local.get 2
                i64.const 9221120279990763520
                i64.add
                local.tee 2
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                local.tee 0
                br_if 3 (;@3;)
                local.get 2
                f64.reinterpret_i64
                local.tee 6
                f64.const 0x0p+0 (;=0;)
                f64.lt
                local.tee 0
                br_if 3 (;@3;)
                i32.const 255
                local.get 6
                f64.const 0x1.fep+7 (;=255;)
                f64.gt
                br_if 4 (;@2;)
                drop
                local.get 6
                f64.nearest
                i32.trunc_sat_f64_s
                br 4 (;@2;)
              end
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_135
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
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.ne
              local.tee 1
              br_if 1 (;@4;)
            end
          end
          local.get 1
          i32.const -1
          global.get 1
          select
          local.set 1
        end
        local.get 0
        i32.const 0
        global.get 1
        select
      end
      local.set 0
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 0
        i32.store
        local.get 1
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i64.store offset=8 align=4
    local.get 3
    local.get 4
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 719
  ;; Direct callers in the API: QTS_RuntimeComputeMemoryUsage, QTS_RuntimeDumpMemoryUsage
  (func $fn_719 (type 0) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 i64 f64)
    global.get 0
    i32.const -64
    i32.add
    local.tee 4
    global.set 0
    local.get 4
    i32.const 0
    i32.const 64
    memory.fill
    local.get 1
    i32.const 0
    i32.const 208
    memory.fill
    local.get 1
    local.get 0
    i64.load32_u offset=16
    i64.store offset=24
    local.get 1
    local.get 0
    i64.load32_u offset=20
    i64.store
    local.get 0
    i64.load32_u offset=24
    local.set 10
    local.get 1
    i64.const 2
    i64.store offset=32
    local.get 1
    local.get 10
    i64.store offset=8
    local.get 1
    local.get 0
    i32.load offset=64
    i32.const 3
    i32.shl
    i32.const 256
    i32.add
    i64.extend_i32_u
    i64.store offset=16
    local.get 0
    i32.const 76
    i32.add
    local.set 2
    local.get 0
    i32.const 72
    i32.add
    local.set 8
    loop  ;; label = @1
      local.get 2
      i32.load
      local.tee 5
      local.get 8
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.load offset=16
        local.set 2
        local.get 1
        local.get 1
        i64.load offset=32
        i64.const 2
        i64.add
        i64.store offset=32
        local.get 1
        local.get 1
        i64.load offset=16
        local.get 0
        i32.load offset=64
        i32.const 3
        i32.shl
        i32.const 256
        i32.add
        i64.extend_i32_u
        i64.add
        i64.store offset=16
        local.get 1
        local.get 1
        i64.load offset=192
        local.get 5
        i64.load16_u offset=8
        i64.add
        i64.store offset=192
        local.get 1
        local.get 1
        i64.load offset=200
        local.get 5
        i64.load32_s offset=12
        i64.add
        i64.store offset=200
        block  ;; label = @3
          local.get 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 2
          i32.load8_u offset=16
          br_if 0 (;@3;)
          local.get 2
          i32.load offset=24
          local.set 3
          local.get 1
          local.get 1
          i64.load offset=104
          i64.const 1
          i64.add
          i64.store offset=104
          local.get 1
          local.get 1
          i64.load offset=112
          local.get 3
          i32.const 2
          i32.shl
          local.get 2
          i32.load offset=28
          i32.const 3
          i32.shl
          i32.add
          i32.const 52
          i32.add
          i64.extend_i32_u
          i64.add
          i64.store offset=112
        end
        local.get 5
        i32.const 220
        i32.add
        local.set 2
        local.get 5
        i32.const 216
        i32.add
        local.set 9
        loop  ;; label = @3
          local.get 9
          local.get 2
          i32.load
          local.tee 3
          i32.ne
          if  ;; label = @4
            local.get 1
            local.get 1
            i64.load offset=32
            local.tee 12
            i64.const 1
            i64.add
            local.tee 11
            i64.store offset=32
            local.get 1
            local.get 1
            i64.load offset=16
            i64.const 208
            i64.add
            local.tee 10
            i64.store offset=16
            local.get 3
            i32.load offset=8
            if  ;; label = @5
              local.get 1
              local.get 12
              i64.const 2
              i64.add
              local.tee 11
              i64.store offset=32
              local.get 1
              local.get 10
              local.get 3
              i32.load offset=12
              i32.const 4
              i32.shl
              i64.extend_i32_u
              i64.add
              local.tee 10
              i64.store offset=16
            end
            block  ;; label = @5
              local.get 3
              i32.load offset=20
              i32.eqz
              br_if 0 (;@5;)
              local.get 1
              local.get 11
              i64.const 1
              i64.add
              i64.store offset=32
              local.get 1
              local.get 10
              local.get 3
              i32.load offset=24
              local.tee 6
              i32.const 20
              i32.mul
              i64.extend_i32_u
              i64.add
              i64.store offset=16
              i32.const 0
              local.set 2
              loop  ;; label = @6
                local.get 2
                local.get 6
                i32.ge_s
                br_if 1 (;@5;)
                block  ;; label = @7
                  local.get 3
                  i32.load offset=20
                  local.get 2
                  i32.const 20
                  i32.mul
                  i32.add
                  local.tee 7
                  i32.load offset=8
                  br_if 0 (;@7;)
                  local.get 7
                  i32.load offset=4
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 1
                  local.get 1
                  i64.load offset=32
                  i64.const 1
                  i64.add
                  i64.store offset=32
                  local.get 7
                  i32.load offset=4
                  i64.load offset=24
                  local.get 4
                  call $fn_152
                  local.get 3
                  i32.load offset=24
                  local.set 6
                end
                local.get 2
                i32.const 1
                i32.add
                local.set 2
                br 0 (;@6;)
              end
              unreachable
            end
            local.get 3
            i32.load offset=32
            if  ;; label = @5
              local.get 1
              local.get 1
              i64.load offset=32
              i64.const 1
              i64.add
              i64.store offset=32
              local.get 1
              local.get 1
              i64.load offset=16
              local.get 3
              i32.load offset=36
              i32.const 2
              i32.shl
              i64.extend_i32_u
              i64.add
              i64.store offset=16
            end
            local.get 3
            i32.load offset=44
            if  ;; label = @5
              local.get 1
              local.get 1
              i64.load offset=32
              i64.const 1
              i64.add
              i64.store offset=32
              local.get 1
              local.get 1
              i64.load offset=16
              local.get 3
              i32.load offset=48
              i32.const 4
              i32.shl
              i64.extend_i32_u
              i64.add
              i64.store offset=16
            end
            local.get 3
            i64.load offset=60
            local.get 4
            call $fn_152
            local.get 3
            i64.load offset=68
            local.get 4
            call $fn_152
            local.get 3
            i32.const 4
            i32.add
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 5
        i32.const 4
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 0
    i32.const 84
    i32.add
    local.set 2
    local.get 0
    i32.const 80
    i32.add
    local.set 9
    loop  ;; label = @1
      local.get 2
      i32.load
      local.tee 3
      local.get 9
      i32.eq
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 3
              i32.const 4
              i32.sub
              local.tee 8
              i32.load8_u
              i32.const 15
              i32.and
              br_table 1 (;@4;) 0 (;@5;) 2 (;@3;)
            end
            local.get 3
            i32.load offset=24
            if (result i32)  ;; label = @5
              local.get 3
              i32.load16_u offset=34
              local.get 3
              i32.load16_u offset=32
              i32.add
              i32.const 12
              i32.mul
              i32.const 68
              i32.add
            else
              i32.const 68
            end
            local.set 6
            local.get 3
            i32.load offset=48
            if  ;; label = @5
              i32.const 0
              local.set 2
              local.get 3
              i32.load offset=52
              local.tee 7
              local.set 5
              loop  ;; label = @6
                local.get 2
                local.get 5
                i32.ge_s
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i32.load offset=48
                  local.get 2
                  i32.const 3
                  i32.shl
                  i32.add
                  i64.load
                  local.get 4
                  call $fn_152
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                  local.get 3
                  i32.load offset=52
                  local.set 5
                  br 1 (;@6;)
                end
              end
              local.get 7
              i32.const 3
              i32.shl
              local.get 6
              i32.add
              local.set 6
            end
            local.get 3
            i32.load offset=28
            if  ;; label = @5
              local.get 3
              i32.load offset=56
              i32.const 3
              i32.shl
              local.get 6
              i32.add
              local.set 6
            end
            block  ;; label = @5
              local.get 3
              i32.load16_u offset=9 align=1
              local.tee 5
              i32.const 2048
              i32.and
              br_if 0 (;@5;)
              local.get 3
              i32.load offset=12
              i32.eqz
              br_if 0 (;@5;)
              local.get 4
              local.get 4
              i64.load offset=40
              local.get 3
              i64.load32_s offset=16
              i64.add
              i64.store offset=40
            end
            block (result i32)  ;; label = @5
              i32.const 0
              local.get 5
              i32.const 1024
              i32.and
              i32.eqz
              br_if 0 (;@5;)
              drop
              block (result i32)  ;; label = @6
                local.get 3
                i32.load offset=76
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.const 20
                  i32.add
                  local.set 6
                  i32.const 0
                  br 1 (;@6;)
                end
                local.get 6
                local.get 3
                i32.load offset=64
                i32.add
                i32.const 21
                i32.add
                local.set 6
                i32.const 1
              end
              local.tee 2
              local.get 3
              i32.load offset=68
              local.tee 5
              i32.eqz
              br_if 0 (;@5;)
              drop
              local.get 4
              local.get 4
              i64.load offset=48
              i64.const 1
              i64.add
              i64.store offset=48
              local.get 4
              local.get 4
              i64.load offset=56
              local.get 5
              i64.extend_i32_s
              i64.add
              i64.store offset=56
              local.get 2
              i32.const 1
              i32.add
            end
            local.set 2
            local.get 4
            local.get 4
            i64.load offset=24
            i64.const 1
            i64.add
            i64.store offset=24
            local.get 4
            local.get 4
            f64.load offset=32
            local.get 6
            f64.convert_i32_s
            f64.add
            f64.store offset=32
            local.get 4
            local.get 4
            f64.load
            local.get 2
            f64.convert_i32_u
            f64.add
            f64.store
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=12
          local.set 7
          local.get 1
          local.get 1
          i64.load offset=72
          i64.const 1
          i64.add
          i64.store offset=72
          block  ;; label = @4
            local.get 3
            i32.load offset=16
            i32.eqz
            br_if 0 (;@4;)
            local.get 1
            local.get 1
            i64.load offset=32
            i64.const 1
            i64.add
            i64.store offset=32
            local.get 1
            local.get 1
            i64.load offset=96
            local.get 7
            i32.load offset=28
            i32.const 3
            i32.shl
            i64.extend_i32_u
            i64.add
            i64.store offset=96
            local.get 1
            local.get 1
            i64.load offset=88
            local.get 7
            i32.load offset=32
            local.tee 6
            i64.extend_i32_s
            i64.add
            i64.store offset=88
            local.get 7
            i32.const 48
            i32.add
            local.set 2
            i32.const 0
            local.set 5
            loop  ;; label = @5
              local.get 5
              local.get 6
              i32.ge_s
              br_if 1 (;@4;)
              block  ;; label = @6
                local.get 2
                i32.load offset=4
                i32.eqz
                br_if 0 (;@6;)
                local.get 2
                i32.load
                i32.const 1073741823
                i32.gt_u
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=16
                local.get 5
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.get 4
                call $fn_152
                local.get 7
                i32.load offset=32
                local.set 6
              end
              local.get 5
              i32.const 1
              i32.add
              local.set 5
              local.get 2
              i32.const 8
              i32.add
              local.set 2
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 7
          i32.load8_u offset=16
          i32.eqz
          if  ;; label = @4
            local.get 7
            i32.load offset=24
            local.set 2
            local.get 1
            local.get 1
            i64.load offset=104
            i64.const 1
            i64.add
            i64.store offset=104
            local.get 1
            local.get 1
            i64.load offset=112
            local.get 2
            i32.const 2
            i32.shl
            local.get 7
            i32.load offset=28
            i32.const 3
            i32.shl
            i32.add
            i32.const 52
            i32.add
            i64.extend_i32_u
            i64.add
            i64.store offset=112
          end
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
                                local.get 3
                                i32.const 2
                                i32.sub
                                i32.load16_u
                                i32.const 2
                                i32.sub
                                br_table 0 (;@14;) 10 (;@4;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 2 (;@12;) 0 (;@14;) 1 (;@13;) 2 (;@12;) 10 (;@4;) 3 (;@11;) 4 (;@10;) 5 (;@9;) 6 (;@8;) 10 (;@4;) 8 (;@6;) 7 (;@7;) 9 (;@5;) 9 (;@5;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 10 (;@4;) 2 (;@12;) 10 (;@4;)
                              end
                              local.get 1
                              local.get 1
                              i64.load offset=168
                              i64.const 1
                              i64.add
                              i64.store offset=168
                              local.get 8
                              i32.load8_u offset=1
                              i32.const 8
                              i32.and
                              i32.eqz
                              br_if 10 (;@3;)
                              local.get 1
                              local.get 1
                              i64.load offset=176
                              i64.const 1
                              i64.add
                              i64.store offset=176
                              local.get 3
                              i32.load offset=28
                              i32.eqz
                              br_if 10 (;@3;)
                              local.get 1
                              local.get 1
                              i64.load offset=32
                              i64.const 1
                              i64.add
                              i64.store offset=32
                              local.get 1
                              local.get 1
                              i64.load offset=16
                              local.get 3
                              i32.load offset=32
                              i32.const 3
                              i32.shl
                              i64.extend_i32_u
                              i64.add
                              i64.store offset=16
                              local.get 1
                              local.get 1
                              i64.load offset=184
                              local.get 3
                              i64.load32_u offset=32
                              i64.add
                              i64.store offset=184
                              i32.const 0
                              local.set 2
                              loop  ;; label = @14
                                local.get 2
                                local.get 3
                                i32.load offset=32
                                i32.ge_u
                                br_if 11 (;@3;)
                                local.get 3
                                i32.load offset=28
                                local.get 2
                                i32.const 3
                                i32.shl
                                i32.add
                                i64.load
                                local.get 4
                                call $fn_152
                                local.get 2
                                i32.const 1
                                i32.add
                                local.set 2
                                br 0 (;@14;)
                              end
                              unreachable
                            end
                            local.get 8
                            i32.load8_u offset=1
                            i32.const 8
                            i32.and
                            i32.eqz
                            br_if 9 (;@3;)
                            local.get 1
                            local.get 1
                            i64.load offset=176
                            i64.const 1
                            i64.add
                            i64.store offset=176
                            local.get 3
                            i32.load offset=28
                            i32.eqz
                            br_if 9 (;@3;)
                            local.get 1
                            local.get 1
                            i64.load offset=32
                            i64.const 1
                            i64.add
                            i64.store offset=32
                            local.get 1
                            local.get 1
                            i64.load offset=16
                            local.get 3
                            i32.load offset=32
                            i32.const 2
                            i32.shl
                            i64.extend_i32_u
                            i64.add
                            i64.store offset=16
                            local.get 1
                            local.get 1
                            i64.load offset=184
                            local.get 3
                            i64.load32_u offset=32
                            i64.add
                            i64.store offset=184
                            i32.const 0
                            local.set 2
                            loop  ;; label = @13
                              local.get 2
                              local.get 3
                              i32.load offset=32
                              i32.ge_u
                              br_if 10 (;@3;)
                              local.get 3
                              i32.load offset=28
                              local.get 2
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              i32.load offset=16
                              i64.load
                              local.get 4
                              call $fn_152
                              local.get 2
                              i32.const 1
                              i32.add
                              local.set 2
                              br 0 (;@13;)
                            end
                            unreachable
                          end
                          local.get 3
                          i64.load offset=24
                          local.get 4
                          call $fn_152
                          br 8 (;@3;)
                        end
                        local.get 1
                        local.get 1
                        i64.load offset=160
                        i64.const 1
                        i64.add
                        i64.store offset=160
                        br 7 (;@3;)
                      end
                      local.get 3
                      i32.load offset=28
                      local.tee 8
                      i32.eqz
                      br_if 6 (;@3;)
                      local.get 3
                      i32.load offset=24
                      local.set 7
                      local.get 1
                      local.get 1
                      i64.load offset=32
                      i64.const 1
                      i64.add
                      i64.store offset=32
                      local.get 1
                      local.get 1
                      i64.load offset=128
                      local.get 7
                      i32.load offset=64
                      local.tee 6
                      i32.const 2
                      i32.shl
                      i64.extend_i32_u
                      i64.add
                      i64.store offset=128
                      i32.const 0
                      local.set 2
                      loop  ;; label = @10
                        local.get 2
                        local.get 6
                        i32.ge_s
                        br_if 7 (;@3;)
                        block  ;; label = @11
                          local.get 8
                          local.get 2
                          i32.const 2
                          i32.shl
                          i32.add
                          i32.load
                          local.tee 5
                          i32.eqz
                          br_if 0 (;@11;)
                          local.get 1
                          f64.const 0x1p+0 (;=1;)
                          local.get 5
                          i32.load
                          f64.convert_i32_s
                          local.tee 22
                          f64.div
                          local.get 1
                          i64.load offset=32
                          f64.convert_i64_s
                          f64.add
                          i64.trunc_sat_f64_s
                          i64.store offset=32
                          local.get 1
                          f64.const 0x1p+5 (;=32;)
                          local.get 22
                          f64.div
                          local.get 1
                          i64.load offset=128
                          f64.convert_i64_s
                          f64.add
                          i64.trunc_sat_f64_s
                          i64.store offset=128
                          local.get 5
                          i32.load offset=16
                          local.get 5
                          i32.const 24
                          i32.add
                          i32.ne
                          br_if 0 (;@11;)
                          local.get 5
                          i64.load offset=24
                          local.get 4
                          call $fn_152
                          local.get 7
                          i32.load offset=64
                          local.set 6
                        end
                        local.get 2
                        i32.const 1
                        i32.add
                        local.set 2
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                    local.get 3
                    i32.load offset=24
                    local.tee 6
                    i32.const 24
                    i32.add
                    local.set 5
                    i32.const 0
                    local.set 2
                    loop  ;; label = @9
                      local.get 2
                      local.get 6
                      i32.load offset=16
                      local.tee 7
                      i32.ge_s
                      i32.eqz
                      if  ;; label = @10
                        local.get 5
                        local.get 2
                        i32.const 3
                        i32.shl
                        i32.add
                        i64.load
                        local.get 4
                        call $fn_152
                        local.get 2
                        i32.const 1
                        i32.add
                        local.set 2
                        br 1 (;@9;)
                      end
                    end
                    local.get 1
                    local.get 1
                    i64.load offset=32
                    i64.const 1
                    i64.add
                    i64.store offset=32
                    local.get 1
                    local.get 1
                    i64.load offset=16
                    local.get 7
                    i32.const 3
                    i32.shl
                    i32.const 24
                    i32.add
                    i64.extend_i32_u
                    i64.add
                    i64.store offset=16
                    br 5 (;@3;)
                  end
                  local.get 3
                  i32.load offset=24
                  local.tee 6
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 6
                  i32.const 8
                  i32.add
                  local.set 5
                  i32.const 0
                  local.set 2
                  loop  ;; label = @8
                    local.get 2
                    local.get 6
                    i32.load8_u offset=5
                    local.tee 7
                    i32.ge_u
                    i32.eqz
                    if  ;; label = @9
                      local.get 5
                      local.get 2
                      i32.const 3
                      i32.shl
                      i32.add
                      i64.load
                      local.get 4
                      call $fn_152
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      br 1 (;@8;)
                    end
                  end
                  local.get 1
                  local.get 1
                  i64.load offset=32
                  i64.const 1
                  i64.add
                  i64.store offset=32
                  local.get 1
                  local.get 1
                  i64.load offset=16
                  local.get 7
                  i64.extend_i32_u
                  i64.const 3
                  i64.shl
                  i64.add
                  i64.const 8
                  i64.add
                  i64.store offset=16
                  br 4 (;@3;)
                end
                local.get 3
                i32.load offset=24
                local.get 4
                call $fn_579
                local.get 3
                i32.load offset=28
                local.get 4
                call $fn_579
                br 3 (;@3;)
              end
              local.get 3
              i32.load offset=24
              local.tee 2
              i32.eqz
              br_if 2 (;@3;)
              local.get 2
              i64.load
              local.get 4
              call $fn_152
              local.get 1
              local.get 1
              i64.load offset=32
              i64.const 1
              i64.add
              i64.store offset=32
              local.get 1
              local.get 1
              i64.load offset=16
              i64.const 24
              i64.add
              i64.store offset=16
              br 2 (;@3;)
            end
            local.get 3
            i32.load offset=24
            local.tee 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.get 1
            i64.load offset=32
            local.tee 10
            i64.const 1
            i64.add
            i64.store offset=32
            local.get 1
            local.get 1
            i64.load offset=16
            i64.const 32
            i64.add
            local.tee 11
            i64.store offset=16
            local.get 2
            i32.load offset=12
            i32.eqz
            br_if 1 (;@3;)
            local.get 1
            local.get 10
            i64.const 2
            i64.add
            i64.store offset=32
            local.get 1
            local.get 11
            local.get 2
            i64.load32_s
            i64.add
            i64.store offset=16
            br 1 (;@3;)
          end
          local.get 3
          i32.load offset=24
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i64.load offset=32
          i64.const 1
          i64.add
          i64.store offset=32
        end
        local.get 3
        i32.const 4
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 1
    local.get 1
    i64.load offset=80
    local.get 1
    i64.load offset=72
    local.tee 11
    i64.const 48
    i64.mul
    i64.add
    local.tee 12
    i64.store offset=80
    local.get 1
    local.get 1
    i64.load offset=16
    local.get 0
    i32.load offset=236
    local.tee 2
    i32.const 2
    i32.shl
    i64.extend_i32_u
    i64.add
    local.tee 13
    i64.store offset=16
    i32.const 0
    local.set 5
    local.get 2
    i32.const 0
    local.get 2
    i32.const 0
    i32.gt_s
    select
    local.set 3
    local.get 1
    i64.load offset=32
    local.set 10
    loop  ;; label = @1
      local.get 3
      local.get 5
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=244
        local.get 5
        i32.const 2
        i32.shl
        i32.add
        local.set 2
        loop  ;; label = @3
          local.get 2
          i32.load
          local.tee 2
          if  ;; label = @4
            local.get 2
            i32.load offset=24
            local.set 6
            local.get 1
            local.get 1
            i64.load offset=104
            i64.const 1
            i64.add
            i64.store offset=104
            local.get 1
            local.get 1
            i64.load offset=112
            local.get 6
            i32.const 2
            i32.shl
            local.get 2
            i32.load offset=28
            i32.const 3
            i32.shl
            i32.add
            i32.const 52
            i32.add
            i64.extend_i32_u
            i64.add
            i64.store offset=112
            local.get 2
            i32.const 40
            i32.add
            local.set 2
            br 1 (;@3;)
          end
        end
        local.get 5
        i32.const 1
        i32.add
        local.set 5
        br 1 (;@1;)
      end
    end
    local.get 1
    local.get 10
    i64.const 3
    i64.add
    local.tee 14
    i64.store offset=32
    local.get 1
    local.get 0
    i32.load offset=40
    local.tee 6
    i64.extend_i32_s
    i64.store offset=40
    local.get 1
    local.get 0
    i32.load offset=44
    local.tee 3
    local.get 0
    i32.load offset=36
    i32.add
    i32.const 2
    i32.shl
    i64.extend_i32_u
    local.tee 10
    i64.store offset=48
    i32.const 0
    local.set 2
    local.get 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.set 5
    loop  ;; label = @1
      local.get 2
      local.get 5
      i32.ne
      if  ;; label = @2
        local.get 0
        i32.load offset=56
        local.get 2
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 3
        i32.const 1
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 10
          local.get 3
          i32.load offset=4
          local.tee 3
          i32.const 31
          i32.shr_s
          local.get 3
          i32.const 2147483647
          i32.and
          local.get 3
          i32.const 31
          i32.shr_u
          i32.shl
          i32.add
          i32.const 17
          i32.add
          i64.extend_i32_u
          i64.add
          local.tee 10
          i64.store offset=48
        end
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end
    local.get 1
    local.get 4
    f64.load offset=8
    call $fn_443
    i64.trunc_sat_f64_s
    local.tee 15
    i64.store offset=56
    local.get 1
    local.get 4
    f64.load offset=16
    call $fn_443
    i64.trunc_sat_f64_s
    local.tee 16
    i64.store offset=64
    local.get 1
    local.get 4
    i64.load offset=24
    local.tee 17
    i64.store offset=120
    local.get 1
    local.get 4
    f64.load offset=32
    call $fn_443
    i64.trunc_sat_f64_s
    local.tee 18
    i64.store offset=128
    local.get 1
    local.get 4
    i64.load offset=40
    local.tee 19
    i64.store offset=136
    local.get 1
    local.get 4
    i64.load offset=48
    local.tee 20
    i64.store offset=144
    local.get 1
    local.get 4
    i64.load offset=56
    local.tee 21
    i64.store offset=152
    local.get 4
    f64.load
    local.set 22
    local.get 1
    local.get 1
    i64.load offset=112
    local.get 1
    i64.load offset=96
    local.get 21
    local.get 19
    local.get 12
    local.get 13
    i64.add
    local.get 16
    i64.add
    local.get 18
    i64.add
    i64.add
    i64.add
    local.get 10
    i64.add
    i64.add
    i64.add
    i64.store offset=16
    local.get 1
    local.get 22
    call $fn_443
    local.get 6
    f64.convert_i32_s
    f64.add
    local.get 15
    f64.convert_i64_s
    f64.add
    local.get 11
    f64.convert_i64_s
    f64.add
    local.get 1
    i64.load offset=104
    f64.convert_i64_s
    f64.add
    local.get 17
    f64.convert_i64_s
    f64.add
    local.get 20
    f64.convert_i64_s
    f64.add
    local.get 14
    f64.convert_i64_s
    f64.add
    i64.trunc_sat_f64_s
    i64.store offset=32
    local.get 4
    i32.const -64
    i32.sub
    global.set 0)
  ;; Function 720
  (func $fn_720 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32 f64 i64)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=4 align=4
      local.set 1
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 2
      i32.load offset=16
      local.set 2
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
        i32.const 0
        local.set 4
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 7
        i64.eqz
        local.get 7
        i32.wrap_i64
        i32.const 9
        i32.add
        i32.const 17
        i32.ge_u
        i32.or
        i32.eqz
        local.set 3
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
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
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
          i32.const -1
          local.set 4
          local.get 0
          br_if 1 (;@2;)
          local.get 2
          f64.load offset=8
          local.tee 6
          i64.reinterpret_f64
          i64.const 9223372036854775807
          i64.and
          i64.const 9218868437227405312
          i64.lt_u
          local.get 6
          f64.floor
          local.get 6
          f64.eq
          i32.and
          local.set 4
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        local.get 4
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 2
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 721
  (func $fn_721 (type 13) (param i32 i32) (result i64)
    (local i64 i64 i64 i32 i32 i32)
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
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i64.load offset=8 align=4
      local.set 2
      local.get 1
      i32.load offset=16
      local.set 6
      local.get 1
      i64.load offset=20 align=4
      local.set 3
      local.get 1
      i32.load offset=4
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
        local.get 1
        i32.const 0
        i32.lt_s
        if  ;; label = @3
          local.get 1
          i32.const 2147483647
          i32.and
          i64.extend_i32_u
          return
        end
        local.get 0
        i32.load offset=16
        local.tee 6
        i32.load offset=44
        local.get 1
        i32.gt_u
        local.set 7
      end
      block  ;; label = @2
        local.get 7
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.load offset=56
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 6
            i32.load offset=8
            i32.const -1073741824
            i32.and
            i32.const 1073741824
            i32.ne
            local.set 7
            i64.const 12884901888
            local.set 2
          end
          block  ;; label = @4
            global.get 1
            if (result i32)  ;; label = @5
              local.get 7
            else
              local.get 7
              br_if 1 (;@4;)
              local.get 1
              i32.const 145
              i32.sub
              local.tee 1
              i32.const 4
              i32.ge_u
            end
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.load offset=4
                local.tee 1
                i32.const 2147483647
                i32.and
                i32.eqz
                br_if 2 (;@4;)
                block (result i32)  ;; label = @7
                  local.get 1
                  i32.const 0
                  i32.lt_s
                  if  ;; label = @8
                    local.get 6
                    i32.load16_u offset=16
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.load8_u offset=16
                end
                local.tee 1
                i32.const 58
                i32.sub
                i32.const -10
                i32.lt_u
                local.get 1
                i32.const 45
                i32.ne
                i32.and
                local.tee 1
                br_if 2 (;@4;)
                local.get 6
                i64.extend_i32_u
                i64.const -30064771072
                i64.or
                local.set 2
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_691
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 2
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i64.const -4294967296
                i64.and
                local.tee 3
                i64.const 25769803776
                i64.eq
                local.tee 1
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_41
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              local.get 1
              local.get 3
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.eq
              global.get 1
              select
              local.tee 1
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 5
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  call $fn_20
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  return
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                local.get 3
                i32.wrap_i64
                call $fn_710
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                call $fn_20
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.const 1
              local.get 1
              select
              i32.eqz
              br_if 3 (;@2;)
              global.get 1
              i32.eqz
              local.get 5
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_20
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 12884901888
                return
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 3
              i32.shl
              i64.load offset=39160
              local.set 2
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 13990
          i32.const 18527
          i32.const 3242
          i32.const 21829
          call $host_b
          unreachable
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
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
    i32.store offset=4
    local.get 5
    local.get 2
    i64.store offset=8 align=4
    local.get 5
    local.get 6
    i32.store offset=16
    local.get 5
    local.get 3
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 722
  (func $fn_722 (type 32) (param i32 i64 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 3
      local.get 4
      i32.load offset=12
      local.set 5
      local.get 4
      i32.load offset=16
      local.set 6
      local.get 4
      i32.load offset=4
      local.set 2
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
        local.get 1
        i32.wrap_i64
        local.tee 6
        i32.load offset=20
        local.tee 5
        i32.const 48
        i32.add
        local.set 8
        local.get 5
        i32.load offset=24
        local.get 2
        i32.and
        i32.const -1
        i32.xor
        i32.const 2
        i32.shl
        local.get 5
        i32.add
        i32.load
        local.set 5
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              loop  ;; label = @6
                local.get 5
                i32.eqz
                br_if 2 (;@4;)
                local.get 8
                local.get 5
                i32.const 1
                i32.sub
                local.tee 4
                i32.const 3
                i32.shl
                i32.add
                local.tee 9
                i32.load
                local.set 5
                local.get 9
                i32.load offset=4
                local.get 2
                i32.ne
                if  ;; label = @7
                  local.get 5
                  i32.const 67108863
                  i32.and
                  local.set 5
                  br 1 (;@6;)
                end
              end
              local.get 5
              i32.const -1073741824
              i32.ge_s
              br_if 3 (;@2;)
              local.get 6
              i32.load offset=24
              local.get 4
              i32.const 3
              i32.shl
              i32.add
              i32.load
              local.tee 5
              i32.load
              i32.const 1
              i32.add
              local.set 4
              local.get 5
              local.get 4
              i32.store
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              local.get 2
              call $fn_329
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 0
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              br_if 2 (;@3;)
              local.get 5
              i64.const 12884901888
              i64.store offset=24
              local.get 5
              return
            end
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            call $fn_200
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 5
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 20206
        i32.const 18527
        i32.const 16726
        i32.const 10292
        call $host_b
        unreachable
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
    local.get 2
    i32.store offset=4
    local.get 4
    local.get 3
    i32.store offset=8
    local.get 4
    local.get 5
    i32.store offset=12
    local.get 4
    local.get 6
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 723
  (func $fn_723 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i64.load offset=16 align=4
      local.set 6
      local.get 4
      i32.load offset=4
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
        local.get 3
        i32.load
        local.tee 3
        i32.load
        i32.const 1
        i32.eq
        if  ;; label = @3
          i32.const 0
          return
        end
        local.get 2
        i32.load offset=4
        local.set 2
        local.get 1
        i32.load offset=32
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
        local.get 2
        i32.const 39
        call $fn_127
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
        i32.eqz
        if  ;; label = @3
          i32.const -1
          return
        end
        local.get 1
        local.get 3
        i32.store
        local.get 3
        local.get 3
        i32.load
        i32.const 1
        i32.add
        i32.store
        local.get 3
        i64.load offset=24
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_20
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        i64.const 17179869184
        i64.store offset=24
        local.get 3
        i32.const 0
        i32.store16 offset=6
        i32.const 0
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 6
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 724
  (func $fn_724 (type 33) (param i64) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.wrap_i64
    local.tee 3
    i32.load offset=20
    local.tee 1
    i32.const 48
    i32.add
    local.set 4
    local.get 1
    local.get 1
    i32.load offset=24
    i32.const -1
    i32.xor
    i32.const 2
    i32.shl
    i32.const -236
    i32.or
    i32.add
    i32.load
    local.set 1
    loop  ;; label = @1
      local.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 4
      local.get 1
      i32.const 1
      i32.sub
      local.tee 5
      i32.const 3
      i32.shl
      i32.add
      local.tee 1
      i32.load
      local.set 2
      local.get 1
      i32.load offset=4
      i32.const 58
      i32.ne
      if  ;; label = @2
        local.get 2
        i32.const 67108863
        i32.and
        local.set 1
        br 1 (;@1;)
      end
    end
    i32.const 1
    local.set 1
    block  ;; label = @1
      local.get 2
      i32.const 1073741823
      i32.gt_u
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=24
      local.get 5
      i32.const 3
      i32.shl
      i32.add
      i64.load
      local.tee 0
      i64.const -4294967296
      i64.and
      i64.const -30064771072
      i64.ne
      br_if 0 (;@1;)
      local.get 0
      i32.wrap_i64
      i32.load offset=4
      i32.const 2147483647
      i32.and
      i32.const 0
      i32.ne
      local.set 1
    end
    local.get 1)
  ;; Function 725
  (func $fn_725 (type 99) (param i32 i32 i32 i64 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 72
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 8
      i32.load
      local.set 0
      local.get 8
      i32.load offset=8
      local.set 2
      local.get 8
      i64.load offset=12 align=4
      local.set 3
      local.get 8
      i64.load offset=20 align=4
      local.set 4
      local.get 8
      i64.load offset=28 align=4
      local.set 5
      local.get 8
      i32.load offset=36
      local.set 6
      local.get 8
      i32.load offset=40
      local.set 7
      local.get 8
      i32.load offset=44
      local.set 9
      local.get 8
      i32.load offset=48
      local.set 10
      local.get 8
      i64.load offset=52 align=4
      local.set 15
      local.get 8
      i32.load offset=60
      local.set 12
      local.get 8
      i32.load offset=64
      local.set 13
      local.get 8
      i32.load offset=68
      local.set 14
      local.get 8
      i32.load offset=4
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
        local.set 11
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 12
        global.set 0
        local.get 1
        i32.load16_u offset=4
        local.tee 7
        i32.const 1024
        i32.and
        i32.eqz
        local.set 9
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  br_if 1 (;@6;)
                  local.get 1
                  i32.load16_u offset=6
                  local.tee 9
                  i32.const 2
                  i32.eq
                  local.set 10
                end
                local.get 10
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 9
                    local.get 7
                    i32.const 2048
                    i32.and
                    global.get 1
                    select
                    local.tee 9
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 9
                        local.get 2
                        i32.const 0
                        i32.lt_s
                        global.get 1
                        select
                        local.tee 9
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 12
                            local.get 2
                            i32.const 2147483647
                            i32.and
                            local.tee 9
                            i32.store offset=12
                            local.get 1
                            i32.load offset=40
                            local.tee 10
                            local.get 9
                            i32.ne
                            local.tee 9
                            br_if 2 (;@10;)
                            local.get 7
                            i32.const 256
                            i32.and
                            i32.eqz
                            local.tee 9
                            br_if 7 (;@5;)
                            local.get 6
                            i32.const 8
                            i32.shr_u
                            local.get 6
                            i32.and
                            i32.const 7
                            i32.and
                            i32.const 7
                            i32.ne
                            local.tee 7
                            local.get 6
                            i32.const 6144
                            i32.and
                            i32.or
                            local.tee 9
                            br_if 2 (;@10;)
                            local.get 3
                            i64.const -38654705664
                            i64.ge_u
                            local.tee 2
                            if  ;; label = @13
                              local.get 3
                              i32.wrap_i64
                              local.tee 2
                              i32.load
                              i32.const 1
                              i32.add
                              local.set 9
                              local.get 2
                              local.get 9
                              i32.store
                            end
                          end
                          global.get 1
                          i32.eqz
                          local.get 11
                          i32.eqz
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 1
                            local.get 3
                            local.get 6
                            call $fn_525
                            i32.const 0
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 7
                          end
                          global.get 1
                          i32.eqz
                          br_if 9 (;@2;)
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          local.get 12
                          i32.const 12
                          i32.add
                          local.get 2
                          call $fn_178
                          i32.eqz
                          local.tee 9
                          br_if 5 (;@6;)
                        end
                      end
                      local.get 7
                      i32.const -1
                      global.get 1
                      select
                      local.set 7
                      global.get 1
                      i32.eqz
                      local.get 11
                      i32.const 1
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        call $fn_413
                        i32.const 1
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 9
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 9
                        i32.eqz
                        local.tee 9
                        br_if 2 (;@8;)
                        br 8 (;@2;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      local.get 12
                      i32.const 12
                      i32.add
                      local.get 2
                      call $fn_178
                      i32.eqz
                      local.tee 9
                      br_if 3 (;@6;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=24
                    local.tee 9
                    i64.load
                    local.set 15
                    local.get 12
                    i32.const 8
                    i32.add
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  local.get 11
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    local.get 15
                    call $fn_129
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 12
                    i32.load offset=12
                    i32.const 1
                    i32.add
                    local.tee 7
                    local.get 12
                    i32.load offset=8
                    i32.le_u
                    local.tee 10
                    br_if 2 (;@6;)
                    local.get 1
                    i32.load offset=20
                    i32.load8_u offset=51
                    i32.const 8
                    i32.and
                    i32.eqz
                    local.set 10
                  end
                  local.get 10
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 11
                    i32.const 3
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 6
                      i32.const 50
                      call $fn_417
                      i32.const 3
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 7
                    end
                    global.get 1
                    i32.eqz
                    br_if 6 (;@2;)
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i32.const 0
                    i32.ge_s
                    local.tee 10
                    if (result i64)  ;; label = @9
                      local.get 7
                      i64.extend_i32_u
                    else
                      local.get 7
                      f64.convert_i32_u
                      i64.reinterpret_f64
                      local.tee 15
                      i64.const 9218868437227405312
                      i64.gt_u
                      local.set 7
                      i64.const -42949672960
                      local.get 15
                      i64.const 9221120279990763520
                      i64.sub
                      local.get 7
                      select
                    end
                    local.set 15
                  end
                  global.get 1
                  i32.eqz
                  local.get 11
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 9
                    local.get 15
                    call $fn_34
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  i32.const 21
                  i32.sub
                  i32.const 65535
                  i32.and
                  i32.const 11
                  i32.le_u
                  local.set 7
                end
                local.get 7
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 11
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    call $fn_427
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 7
                    i32.eqz
                    local.tee 9
                    br_if 2 (;@6;)
                    local.get 7
                    i32.const 0
                    i32.lt_s
                    local.tee 1
                    br_if 5 (;@3;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 11
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 6
                    i32.const 4039
                    call $fn_136
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.const 65536
                  i32.and
                  local.tee 7
                  br_if 1 (;@6;)
                  local.get 0
                  i32.load offset=16
                  i32.load offset=68
                  local.get 9
                  i32.const 24
                  i32.mul
                  i32.add
                  i32.load offset=20
                  local.tee 7
                  i32.eqz
                  local.tee 9
                  br_if 1 (;@6;)
                  local.get 1
                  i64.extend_i32_u
                  i64.const -4294967296
                  i64.or
                  local.set 15
                  local.get 7
                  i32.load offset=12
                  local.set 7
                end
                local.get 7
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 11
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 15
                    local.get 2
                    local.get 3
                    local.get 4
                    local.get 5
                    local.get 6
                    local.get 7
                    call_indirect (type 34)
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  br_if 5 (;@2;)
                end
                global.get 1
                i32.eqz
                local.get 11
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 15
                  call $fn_157
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 7
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  i32.const 0
                  i32.lt_s
                  br_if 4 (;@3;)
                  local.get 7
                  i32.eqz
                  local.tee 9
                  br_if 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load8_u offset=5
                i32.const 1
                i32.and
                local.tee 9
                br_if 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            local.get 11
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 6
              i32.const 15456
              call $fn_136
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 7
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 14
          local.get 6
          i32.const 6144
          i32.and
          global.get 1
          select
          local.set 14
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 14
                  if  ;; label = @8
                    local.get 6
                    i32.const 5
                    i32.and
                    i32.const 16
                    i32.or
                    local.set 7
                    br 1 (;@7;)
                  end
                  local.get 6
                  i32.const 7
                  i32.and
                  local.set 7
                  local.get 1
                  i32.load16_u offset=6
                  i32.const 49
                  i32.eq
                  br_if 1 (;@6;)
                end
                i32.const 0
                local.set 9
                br 2 (;@4;)
              end
              local.get 1
              i32.load offset=32
              local.tee 13
              i32.load offset=20
              local.tee 9
              i32.const 48
              i32.add
              local.set 10
              local.get 9
              i32.load offset=24
              local.get 2
              i32.and
              i32.const -1
              i32.xor
              i32.const 2
              i32.shl
              local.get 9
              i32.add
              i32.load
              local.set 9
            end
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 9
                    if  ;; label = @9
                      local.get 9
                      i32.const 1
                      i32.sub
                      local.tee 9
                      i32.const 3
                      i32.shl
                      local.get 10
                      i32.add
                      local.tee 8
                      i32.load offset=4
                      local.get 2
                      i32.eq
                      br_if 3 (;@6;)
                      local.get 8
                      i32.load
                      i32.const 67108863
                      i32.and
                      local.set 9
                      br 1 (;@8;)
                    end
                  end
                  i32.const 0
                  local.set 13
                end
                global.get 1
                i32.eqz
                local.get 11
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  i32.const 0
                  call $fn_200
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 9
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 9
                  i32.eqz
                  local.tee 10
                  br_if 4 (;@3;)
                  br 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 13
                i32.load offset=24
                local.get 9
                i32.const 3
                i32.shl
                i32.add
                i32.load
                local.tee 9
                i32.load
                i32.const 1
                i32.add
                local.set 10
                local.get 9
                local.get 10
                i32.store
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              local.get 6
              i32.const 2
              i32.and
              i32.eqz
              local.tee 10
              i32.store8 offset=7
              local.get 7
              i32.const 32
              i32.or
              local.set 7
            end
          end
          global.get 1
          i32.eqz
          local.get 11
          i32.const 11
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            local.get 2
            local.get 7
            call $fn_127
            i32.const 11
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 10
          end
          local.get 7
          local.get 10
          i32.eqz
          global.get 1
          select
          local.tee 7
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const -1
              local.set 7
              local.get 9
              i32.eqz
              local.tee 1
              br_if 3 (;@2;)
              local.get 0
              i32.load offset=16
              local.set 0
            end
            global.get 1
            i32.eqz
            local.get 11
            i32.const 12
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_142
              i32.const 12
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 14
            if  ;; label = @5
              local.get 10
              i32.const 0
              i32.store
              block  ;; label = @6
                local.get 6
                i32.const 2048
                i32.and
                i32.eqz
                br_if 0 (;@6;)
                local.get 0
                local.get 4
                call $fn_49
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.wrap_i64
                local.set 1
                local.get 4
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.load
                  i32.const 1
                  i32.add
                  i32.store
                end
                local.get 10
                local.get 1
                i32.store
              end
              local.get 10
              i32.const 0
              i32.store offset=4
              i32.const 1
              local.set 7
              local.get 6
              i32.const 4096
              i32.and
              i32.eqz
              br_if 3 (;@2;)
              local.get 0
              local.get 5
              call $fn_49
              i32.eqz
              br_if 3 (;@2;)
              local.get 5
              i32.wrap_i64
              local.set 0
              local.get 5
              i64.const -38654705664
              i64.ge_u
              if  ;; label = @6
                local.get 0
                local.get 0
                i32.load
                i32.const 1
                i32.add
                i32.store
              end
              local.get 10
              local.get 0
              i32.store offset=4
              br 3 (;@2;)
            end
            local.get 1
            i32.load16_u offset=6
            i32.const 49
            i32.eq
            local.set 1
          end
          block  ;; label = @4
            local.get 1
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 13
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 11
                i32.const 13
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 13
                  local.get 2
                  call $fn_329
                  drop
                  i32.const 13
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
                local.get 10
                local.get 9
                i32.store
                local.get 6
                i32.const 8192
                i32.and
                if  ;; label = @7
                  local.get 3
                  i64.const -38654705664
                  i64.ge_u
                  if  ;; label = @8
                    local.get 3
                    i32.wrap_i64
                    local.tee 0
                    i32.load
                    i32.const 1
                    i32.add
                    local.set 1
                    local.get 0
                    local.get 1
                    i32.store
                  end
                  local.get 9
                  i32.load offset=16
                  local.get 3
                  i64.store
                  br 3 (;@4;)
                end
                local.get 9
                i32.load offset=16
                i64.const 12884901888
                i64.store
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.const 8192
              i32.and
              if  ;; label = @6
                local.get 3
                i64.const -38654705664
                i64.ge_u
                if  ;; label = @7
                  local.get 3
                  i32.wrap_i64
                  local.tee 0
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 1
                  local.get 0
                  local.get 1
                  i32.store
                end
                local.get 10
                local.get 3
                i64.store
                br 2 (;@4;)
              end
              local.get 10
              i64.const 12884901888
              i64.store
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.set 7
            br 2 (;@2;)
          end
        end
        local.get 7
        i32.const -1
        global.get 1
        select
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 12
        i32.const 16
        i32.add
        global.set 0
        local.get 7
        return
      end
      unreachable
    end
    local.set 8
    global.get 2
    i32.load
    local.get 8
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 8
    local.get 0
    i32.store
    local.get 8
    local.get 1
    i32.store offset=4
    local.get 8
    local.get 2
    i32.store offset=8
    local.get 8
    local.get 3
    i64.store offset=12 align=4
    local.get 8
    local.get 4
    i64.store offset=20 align=4
    local.get 8
    local.get 5
    i64.store offset=28 align=4
    local.get 8
    local.get 6
    i32.store offset=36
    local.get 8
    local.get 7
    i32.store offset=40
    local.get 8
    local.get 9
    i32.store offset=44
    local.get 8
    local.get 10
    i32.store offset=48
    local.get 8
    local.get 15
    i64.store offset=52 align=4
    local.get 8
    local.get 12
    i32.store offset=60
    local.get 8
    local.get 13
    i32.store offset=64
    local.get 8
    local.get 14
    i32.store offset=68
    global.get 2
    global.get 2
    i32.load
    i32.const 72
    i32.add
    i32.store
    i32.const 0)
  ;; Function 726
  (func $fn_726 (type 24) (param i32 i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=8 align=4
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
      i32.load offset=36
      local.set 9
      local.get 4
      i32.load offset=40
      local.set 11
      local.get 4
      i32.load offset=44
      local.set 12
      local.get 4
      i32.load offset=48
      local.set 13
      local.get 4
      i32.load offset=52
      local.set 14
      local.get 4
      i32.load offset=56
      local.set 15
      local.get 4
      i32.load offset=4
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
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 8
        global.set 0
        local.get 8
        i32.const 12
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 10
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 2
        i32.const 0
        call $fn_332
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      local.get 5
      i32.const -1
      global.get 1
      select
      local.set 5
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          br_if 1 (;@2;)
          local.get 1
          i32.load offset=20
          i32.load8_u offset=51
          i32.const 8
          i32.and
          i32.eqz
          local.set 5
        end
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 10
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const 50
            call $fn_417
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 5
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load8_u offset=5
          i32.const 8
          i32.and
          local.set 5
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 5
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.load offset=12
                local.tee 5
                local.get 1
                i32.load offset=40
                local.tee 7
                i32.lt_u
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 3
                local.get 5
                global.get 1
                select
                local.set 3
                loop  ;; label = @7
                  local.get 6
                  local.get 3
                  local.get 7
                  i32.ne
                  global.get 1
                  select
                  local.tee 6
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 3
                      i32.shl
                      local.tee 14
                      local.get 1
                      i32.load offset=36
                      i32.add
                      local.tee 6
                      i64.load
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    local.get 10
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      call $fn_20
                      i32.const 2
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 1
                      i32.add
                      local.set 3
                      br 2 (;@7;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  local.get 5
                  i32.store offset=40
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load offset=24
                local.tee 0
                local.get 5
                i32.const 0
                i32.ge_s
                if (result i64)  ;; label = @7
                  local.get 5
                  i64.extend_i32_u
                else
                  i64.const -42949672960
                  local.get 5
                  f64.convert_i32_u
                  i64.reinterpret_f64
                  local.tee 2
                  i64.const 9221120279990763520
                  i64.sub
                  local.get 2
                  i64.const 9218868437227405312
                  i64.gt_u
                  select
                end
                i64.store
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.const 4
              i32.add
              local.set 5
              local.get 1
              i32.load offset=24
              local.tee 7
              i64.load
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 10
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 5
              local.get 2
              call $fn_129
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 5
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              i32.load offset=12
              local.tee 14
              local.tee 5
              local.get 8
              i32.load offset=4
              local.tee 7
              i32.ge_u
              local.set 6
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                br_if 1 (;@5;)
                local.get 1
                i32.load offset=20
                local.tee 11
                i32.load offset=32
                local.tee 9
                local.get 7
                local.get 5
                i32.sub
                i32.ge_u
                local.set 6
              end
              local.get 6
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 14
                    local.get 7
                    local.tee 5
                    i32.ge_u
                    br_if 3 (;@5;)
                    local.get 5
                    i32.const 1
                    i32.sub
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    call $fn_508
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 6
                    call $fn_329
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 11
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 6
                    call $fn_26
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.const 1
                  local.get 11
                  select
                  i32.eqz
                  br_if 0 (;@7;)
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 11
                i32.const 48
                i32.add
                local.tee 7
                local.set 6
              end
              loop  ;; label = @6
                local.get 15
                local.get 13
                local.get 9
                local.get 12
                i32.le_s
                global.get 1
                select
                local.tee 13
                global.get 1
                select
                local.tee 15
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 6
                  i32.const 0
                  global.get 1
                  select
                  local.set 6
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      local.get 9
                      i32.ge_s
                      br_if 4 (;@5;)
                      local.get 7
                      i32.load offset=4
                      local.tee 9
                      i32.eqz
                      local.set 12
                    end
                    block  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 12
                        br_if 1 (;@9;)
                        local.get 0
                        local.get 8
                        i32.const 8
                        i32.add
                        local.tee 12
                        local.get 9
                        call $fn_178
                        i32.eqz
                        br_if 1 (;@9;)
                        local.get 8
                        i32.load offset=8
                        local.get 5
                        i32.lt_u
                        br_if 1 (;@9;)
                        local.get 7
                        i32.load offset=4
                        local.set 7
                      end
                      global.get 1
                      i32.eqz
                      local.get 10
                      i32.const 7
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 1
                        local.get 7
                        call $fn_329
                        i32.const 7
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 7
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i32.load offset=20
                        local.tee 11
                        local.get 6
                        i32.const 3
                        i32.shl
                        i32.add
                        i32.const 48
                        i32.add
                        local.set 7
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 7
                      i32.const 8
                      i32.add
                      local.set 7
                      local.get 6
                      i32.const 1
                      i32.add
                      local.set 6
                      local.get 11
                      i32.load offset=32
                      local.set 9
                      br 1 (;@8;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                local.get 15
                i32.eqz
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                i32.and
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 6
                    i32.load offset=4
                    local.tee 9
                    i32.eqz
                    local.tee 13
                    br_if 0 (;@8;)
                    local.get 0
                    local.get 8
                    i32.const 8
                    i32.add
                    local.tee 13
                    local.get 9
                    call $fn_178
                    i32.eqz
                    br_if 0 (;@8;)
                    local.get 8
                    i32.load offset=8
                    local.tee 9
                    local.get 5
                    i32.lt_u
                    local.tee 13
                    br_if 0 (;@8;)
                    local.get 5
                    local.get 9
                    i32.const 1
                    i32.add
                    local.get 6
                    i32.load8_u offset=3
                    i32.const 4
                    i32.and
                    local.tee 13
                    select
                    local.set 5
                  end
                  local.get 6
                  i32.const 8
                  i32.add
                  local.set 6
                  local.get 12
                  i32.const 1
                  i32.add
                  local.set 12
                  local.get 11
                  i32.load offset=32
                  local.set 9
                  br 1 (;@6;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.load offset=24
              local.set 1
              local.get 5
              i32.const 0
              i32.ge_s
              if (result i64)  ;; label = @6
                local.get 5
                i64.extend_i32_u
              else
                i64.const -42949672960
                local.get 5
                f64.convert_i32_u
                i64.reinterpret_f64
                local.tee 2
                i64.const 9221120279990763520
                i64.sub
                local.get 2
                i64.const 9218868437227405312
                i64.gt_u
                select
              end
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 10
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              local.get 2
              call $fn_34
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 5
            local.get 14
            i32.gt_u
            i32.and
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 1
            local.set 5
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 10
        i32.const 9
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          i32.const 15678
          call $fn_136
          i32.const 9
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 5
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 16
        i32.add
        global.set 0
        local.get 5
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
    i32.store offset=4
    local.get 4
    local.get 2
    i64.store offset=8 align=4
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
    local.get 4
    local.get 9
    i32.store offset=36
    local.get 4
    local.get 11
    i32.store offset=40
    local.get 4
    local.get 12
    i32.store offset=44
    local.get 4
    local.get 13
    i32.store offset=48
    local.get 4
    local.get 14
    i32.store offset=52
    local.get 4
    local.get 15
    i32.store offset=56
    global.get 2
    global.get 2
    i32.load
    i32.const 60
    i32.add
    i32.store
    i32.const 0)
  ;; Function 727
  ;; Initial table slot: 58
  (func $fn_727 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i64)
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
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 4
        global.set 0
        local.get 4
        local.get 2
        i32.const 0
        i32.gt_s
        if (result i64)  ;; label = @3
          local.get 3
          i64.load
        else
          i64.const 12884901888
        end
        i64.store offset=8
        local.get 4
        i32.const 8
        i32.add
        local.set 2
        local.get 5
        i64.load offset=8
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i64.const 12884901888
        i32.const 1
        local.get 2
        call $fn_29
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
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 16
        i32.add
        global.set 0
        i64.const 12884901888
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 4
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 728
  (func $fn_728 (type 36) (param i32 i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i64.load offset=12 align=4
      local.set 3
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i32.load offset=28
      local.set 8
      local.get 4
      i32.load offset=32
      local.set 9
      local.get 4
      i32.load offset=36
      local.set 10
      local.get 4
      i32.load offset=40
      local.set 11
      local.get 4
      i32.load offset=4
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
        local.tee 11
        global.set 0
        local.get 0
        i32.load offset=16
        local.tee 8
        i32.load offset=176
        local.tee 5
        i32.eqz
        local.set 9
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  local.get 9
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.load8_u
                      i32.const 46
                      i32.ne
                      local.set 5
                    end
                    local.get 5
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 7
                      i32.eqz
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        call $fn_776
                        i32.const 0
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      br_if 2 (;@7;)
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      call $fn_690
                      local.tee 5
                      local.get 1
                      i32.sub
                      i32.const 0
                      local.get 5
                      select
                      local.tee 9
                      local.get 2
                      call $fn_66
                      i32.add
                      local.tee 5
                      i32.const 2
                      i32.add
                      local.set 10
                    end
                    global.get 1
                    i32.eqz
                    local.get 7
                    i32.const 1
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 10
                      call $fn_40
                      i32.const 1
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 5
                      i32.eqz
                      br_if 7 (;@2;)
                      local.get 9
                      if  ;; label = @10
                        local.get 5
                        local.get 1
                        local.get 9
                        memory.copy
                      end
                      local.get 5
                      local.get 9
                      i32.add
                      i32.const 0
                      i32.store8
                      loop  ;; label = @10
                        local.get 2
                        i32.load8_u
                        i32.const 46
                        i32.ne
                        local.tee 1
                        br_if 4 (;@6;)
                        i32.const 2
                        local.set 6
                        block  ;; label = @11
                          block  ;; label = @12
                            local.get 2
                            i32.load8_u offset=1
                            i32.const 46
                            i32.sub
                            local.tee 1
                            br_table 0 (;@12;) 1 (;@11;) 6 (;@6;)
                          end
                          local.get 2
                          i32.load8_u offset=2
                          i32.const 47
                          i32.ne
                          local.tee 1
                          br_if 5 (;@6;)
                          local.get 5
                          i32.load8_u
                          i32.eqz
                          local.tee 1
                          br_if 6 (;@5;)
                          block  ;; label = @12
                            local.get 5
                            call $fn_690
                            local.tee 1
                            i32.const 1
                            i32.add
                            local.get 5
                            local.get 1
                            select
                            local.tee 1
                            i32.load8_u
                            i32.const 46
                            i32.ne
                            br_if 0 (;@12;)
                            local.get 1
                            i32.load8_u offset=1
                            local.tee 6
                            i32.const 46
                            i32.ne
                            if  ;; label = @13
                              local.get 6
                              br_if 1 (;@12;)
                              br 7 (;@6;)
                            end
                            local.get 1
                            i32.load8_u offset=2
                            i32.eqz
                            local.tee 6
                            br_if 6 (;@6;)
                          end
                          local.get 1
                          local.get 1
                          local.get 5
                          i32.gt_u
                          i32.sub
                          i32.const 0
                          i32.store8
                          i32.const 3
                          local.set 6
                        end
                        local.get 2
                        local.get 6
                        i32.add
                        local.set 2
                        br 0 (;@10;)
                      end
                      unreachable
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i32.load offset=192
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 2
                    local.get 6
                    local.get 5
                    call_indirect (type 8)
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 2
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  br_if 3 (;@4;)
                  br 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 5
                i32.load8_u
                i32.eqz
                local.tee 1
                br_if 1 (;@5;)
                local.get 5
                local.get 10
                i32.const 22421
                call $fn_689
                local.set 1
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 10
              local.get 2
              call $fn_689
              local.set 2
            end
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
            call $fn_140
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          local.get 6
          local.get 1
          i32.eqz
          global.get 1
          select
          local.tee 6
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 0
              i32.const 16
              i32.add
              local.set 1
              local.get 0
              i32.load offset=4
              local.set 0
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 4
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 1
              local.get 2
              local.get 0
              call_indirect (type 0)
              i32.const 4
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_753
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
              local.get 0
              i32.load offset=16
              local.tee 5
              i32.const 16
              i32.add
              local.set 8
              local.get 5
              i32.load offset=4
              local.set 5
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 8
              local.get 2
              local.get 5
              call_indirect (type 0)
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_26
              i32.const 6
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_26
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            i32.load offset=184
            local.tee 1
            i32.eqz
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
              local.get 11
              local.get 2
              i32.store
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 23606
              local.get 11
              call $fn_338
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 0
              i32.const 16
              i32.add
              local.set 1
              local.get 0
              i32.load offset=4
              local.set 0
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 9
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 1
              local.get 2
              local.get 0
              call_indirect (type 0)
              i32.const 9
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            i32.load offset=192
            local.set 5
            local.get 8
            i32.load offset=180
            local.set 6
          end
          block  ;; label = @4
            local.get 6
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 7
              i32.const 10
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 5
                local.get 3
                local.get 1
                call_indirect (type 36)
                i32.const 10
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 6
              end
              global.get 1
              i32.eqz
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 7
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              local.get 5
              local.get 1
              call_indirect (type 1)
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 6
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 0
            i32.const 16
            i32.add
            local.set 1
            local.get 0
            i32.load offset=4
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 1
            local.get 2
            local.get 0
            call_indirect (type 0)
            i32.const 12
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
        local.get 6
        i32.const 0
        global.get 1
        select
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 11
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i64.store offset=12 align=4
    local.get 4
    local.get 5
    i32.store offset=20
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 8
    i32.store offset=28
    local.get 4
    local.get 9
    i32.store offset=32
    local.get 4
    local.get 10
    i32.store offset=36
    local.get 4
    local.get 11
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i32.const 0)
  ;; Function 729
  (func $fn_729 (type 46) (param i32 i64 i32 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64)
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
      local.tee 8
      i32.load
      local.set 0
      local.get 8
      i64.load offset=4 align=4
      local.set 1
      local.get 8
      i32.load offset=12
      local.set 2
      local.get 8
      i32.load offset=16
      local.set 3
      local.get 8
      i32.load offset=20
      local.set 4
      local.get 8
      i32.load offset=24
      local.set 5
      local.get 8
      i32.load offset=28
      local.set 6
      local.get 8
      i32.load offset=32
      local.set 9
      local.get 8
      i32.load offset=36
      local.set 10
      local.get 8
      i32.load offset=40
      local.set 8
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
      if (result i32)  ;; label = @2
        local.get 11
      else
        local.get 0
        i32.load offset=248
        local.tee 9
        i32.eqz
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        local.get 7
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 17520
          i32.const 0
          call $fn_23
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 5
          i32.const 64
          i32.and
          local.tee 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          i32.load offset=148
          local.tee 11
          i32.eqz
          br_if 0 (;@3;)
          local.get 11
          local.get 11
          i32.load offset=36
          local.tee 8
          i32.const 8
          i32.or
          i32.store offset=36
        end
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        local.get 4
        local.get 5
        local.get 6
        local.get 9
        call_indirect (type 46)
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
      if  ;; label = @2
        block  ;; label = @3
          local.get 10
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          i32.load offset=16
          i32.load offset=148
          local.tee 0
          i32.eqz
          br_if 0 (;@3;)
          local.get 0
          local.get 8
          i32.store offset=36
        end
        local.get 1
        return
      end
      unreachable
    end
    local.set 7
    global.get 2
    i32.load
    local.get 7
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 7
    local.get 0
    i32.store
    local.get 7
    local.get 1
    i64.store offset=4 align=4
    local.get 7
    local.get 2
    i32.store offset=12
    local.get 7
    local.get 3
    i32.store offset=16
    local.get 7
    local.get 4
    i32.store offset=20
    local.get 7
    local.get 5
    i32.store offset=24
    local.get 7
    local.get 6
    i32.store offset=28
    local.get 7
    local.get 9
    i32.store offset=32
    local.get 7
    local.get 10
    i32.store offset=36
    local.get 7
    local.get 8
    i32.store offset=40
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i64.const 0)
  ;; Function 730
  (func $fn_730 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 5
      local.get 4
      i32.load offset=4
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=24
        i32.const 1
        i32.add
        i32.const 2
        i32.shl
        local.tee 5
        local.get 1
        i32.load offset=28
        i32.const 3
        i32.shl
        i32.add
        i32.const 48
        i32.add
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_40
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 2
            br 1 (;@3;)
          end
          local.get 2
          if  ;; label = @4
            local.get 3
            local.get 1
            i32.load offset=24
            i32.const -1
            i32.xor
            i32.const 2
            i32.shl
            local.get 1
            i32.add
            local.get 2
            memory.copy
          end
          local.get 3
          local.get 5
          i32.add
          local.tee 2
          i32.const 1
          i32.store
          local.get 0
          i32.load offset=16
          local.set 1
          local.get 2
          local.get 2
          i32.load8_u offset=4
          i32.const 224
          i32.and
          i32.const 2
          i32.or
          i32.store8 offset=4
          local.get 1
          i32.load offset=80
          local.tee 3
          local.get 2
          i32.const 8
          i32.add
          local.tee 5
          i32.store offset=4
          local.get 2
          local.get 1
          i32.const 80
          i32.add
          i32.store offset=12
          local.get 2
          local.get 3
          i32.store offset=8
          local.get 1
          local.get 5
          i32.store offset=80
          i32.const 0
          local.set 1
          local.get 2
          i32.const 0
          i32.store8 offset=16
          local.get 2
          i32.load offset=44
          local.tee 3
          if  ;; label = @4
            local.get 3
            local.get 3
            i32.load
            i32.const 1
            i32.add
            i32.store
          end
          local.get 2
          i32.const 48
          i32.add
          local.set 3
          loop  ;; label = @4
            local.get 2
            i32.load offset=32
            local.get 1
            i32.le_u
            br_if 1 (;@3;)
            local.get 0
            local.get 3
            i32.load offset=4
            call $fn_33
            drop
            local.get 3
            i32.const 8
            i32.add
            local.set 3
            local.get 1
            i32.const 1
            i32.add
            local.set 1
            br 0 (;@4;)
          end
          unreachable
        end
        local.get 2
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 731
  (func $fn_731 (type 0) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 68
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i32.load offset=4
      local.set 1
      local.get 7
      i32.load offset=8
      local.set 2
      local.get 7
      i32.load offset=12
      local.set 4
      local.get 7
      i32.load offset=16
      local.set 5
      local.get 7
      i32.load offset=20
      local.set 6
      local.get 7
      i64.load offset=24 align=4
      local.set 16
      local.get 7
      i32.load offset=32
      local.set 8
      local.get 7
      i32.load offset=36
      local.set 9
      local.get 7
      i32.load offset=40
      local.set 10
      local.get 7
      i32.load offset=44
      local.set 11
      local.get 7
      i32.load offset=48
      local.set 12
      local.get 7
      i32.load offset=52
      local.set 13
      local.get 7
      i32.load offset=56
      local.set 14
      local.get 7
      i32.load offset=60
      local.set 15
      local.get 7
      i32.load offset=64
      local.set 7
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 4
        i32.const 16
        i32.sub
        local.tee 11
        global.set 0
        local.get 1
        i32.eqz
        local.set 1
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          br_if 1 (;@2;)
          local.get 0
          i32.const 1
          i32.store8 offset=104
          local.get 0
          i32.const 16
          i32.add
          local.set 9
          local.get 0
          i32.const 112
          i32.add
          local.set 10
          local.get 0
          i32.const 116
          i32.add
          local.set 1
        end
        loop  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 10
            local.get 1
            i32.load
            local.tee 6
            i32.ne
            local.set 1
          end
          block  ;; label = @4
            local.get 1
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i32.load offset=8
                local.set 1
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        br_table 0 (;@10;) 2 (;@8;) 3 (;@7;) 4 (;@6;)
                      end
                      local.get 6
                      i32.const 16
                      i32.sub
                      local.set 13
                      local.get 6
                      i32.const 12
                      i32.sub
                      local.set 14
                      local.get 6
                      i32.const 28
                      i32.sub
                      local.set 15
                      local.get 6
                      i32.const 32
                      i32.sub
                      local.set 7
                      local.get 6
                      i32.const 24
                      i32.sub
                      i32.load
                      local.set 1
                    end
                    loop  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        local.get 15
                        i32.eq
                        local.tee 4
                        br_if 6 (;@4;)
                        local.get 1
                        i32.const 8
                        i32.sub
                        local.set 2
                        local.get 1
                        i64.load offset=16
                        local.set 16
                        local.get 1
                        i32.load offset=4
                        local.set 1
                        local.get 16
                        i64.const -4294967296
                        i64.and
                        i64.const 12884901888
                        i64.eq
                        local.tee 4
                        br_if 1 (;@9;)
                        local.get 16
                        i32.wrap_i64
                        i32.load
                        local.tee 4
                        br_if 1 (;@9;)
                        local.get 13
                        i32.load
                        local.get 16
                        local.get 14
                        i32.load
                        call $fn_321
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 4
                        block  ;; label = @11
                          loop  ;; label = @12
                            local.get 4
                            local.tee 5
                            i32.load
                            local.tee 8
                            i32.eqz
                            local.tee 4
                            br_if 1 (;@11;)
                            local.get 8
                            i32.const 16
                            i32.add
                            local.set 4
                            local.get 2
                            local.get 8
                            i32.ne
                            local.tee 8
                            br_if 0 (;@12;)
                          end
                          local.get 5
                          local.get 4
                          i32.load
                          local.tee 4
                          i32.store
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 3
                      i32.eqz
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 7
                        local.get 2
                        call $fn_504
                        i32.const 0
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 0 (;@9;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i64.load offset=16
                    local.tee 16
                    i64.const -4294967296
                    i64.and
                    i64.const 12884901888
                    i64.eq
                    local.tee 1
                    br_if 4 (;@4;)
                    local.get 16
                    i32.wrap_i64
                    i32.load
                    local.tee 1
                    br_if 4 (;@4;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 3
                  i32.const 1
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 16
                    call $fn_156
                    i32.const 1
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i64.const 12884901888
                    i64.store offset=16
                    br 4 (;@4;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.const 12
                  i32.add
                  local.set 5
                  local.get 6
                  i32.load offset=16
                  local.set 4
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    local.get 4
                    local.tee 1
                    i32.eq
                    local.tee 4
                    br_if 4 (;@4;)
                    local.get 1
                    i64.load offset=24
                    local.tee 16
                    i64.const -4294967296
                    i64.and
                    i64.const 12884901888
                    i64.eq
                    local.set 2
                    local.get 1
                    i32.load offset=4
                    local.set 4
                  end
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      br_if 1 (;@8;)
                      local.get 16
                      i32.wrap_i64
                      i32.load
                      local.tee 2
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 3
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 16
                      call $fn_156
                      i32.const 2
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
                      i64.const 12884901888
                      i64.store offset=24
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i64.load offset=8
                    local.tee 16
                    i64.const -4294967296
                    i64.and
                    i64.const 12884901888
                    i64.eq
                    local.tee 2
                    br_if 1 (;@7;)
                    local.get 16
                    i32.wrap_i64
                    i32.load
                    local.tee 2
                    br_if 1 (;@7;)
                    local.get 11
                    local.get 6
                    i64.load offset=24
                    i64.store
                    local.get 11
                    local.get 1
                    i64.load offset=16
                    local.tee 16
                    i64.store offset=8
                    local.get 6
                    i32.load offset=20
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 3
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    i32.const 59
                    i32.const 2
                    local.get 11
                    call $fn_336
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i64.load offset=8
                    local.set 16
                  end
                  global.get 1
                  i32.eqz
                  local.get 3
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 16
                    call $fn_156
                    i32.const 4
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i64.load offset=24
                    local.set 16
                  end
                  global.get 1
                  i32.eqz
                  local.get 3
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 16
                    call $fn_156
                    i32.const 5
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i64.load offset=16
                    local.set 16
                  end
                  global.get 1
                  i32.eqz
                  local.get 3
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 16
                    call $fn_35
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.load
                    local.tee 2
                    local.get 1
                    i32.load offset=4
                    local.tee 8
                    i32.store offset=4
                    local.get 8
                    local.get 2
                    i32.store
                    local.get 1
                    i64.const 0
                    i64.store
                    local.get 0
                    i32.load offset=4
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 3
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 9
                    local.get 1
                    local.get 2
                    call_indirect (type 0)
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 0 (;@7;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                call $fn_47
                unreachable
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store8 offset=104
            end
            global.get 1
            i32.eqz
            local.get 3
            i32.const 8
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_550
              i32.const 8
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i32.const 4
            i32.add
            local.set 1
            br 1 (;@3;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        local.get 0
        i32.const 96
        i32.add
        local.tee 6
        i32.store offset=100
        local.get 0
        local.get 6
        i32.store offset=96
        local.get 0
        i32.const 84
        i32.add
        local.set 2
        local.get 0
        i32.const 80
        i32.add
        local.set 8
        local.get 0
        i32.load offset=84
        local.set 5
        local.get 0
        i32.const 100
        i32.add
        local.set 4
      end
      loop  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          local.get 5
          local.tee 1
          i32.eq
          local.set 5
        end
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  local.get 2
                  i32.load
                  local.tee 1
                  i32.eq
                  local.set 5
                end
                local.get 5
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 1
                  local.get 4
                  global.get 1
                  select
                  local.set 1
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 6
                      local.get 1
                      i32.load
                      local.tee 1
                      i32.eq
                      local.tee 5
                      br_if 3 (;@6;)
                      local.get 1
                      i32.const 8
                      i32.sub
                      local.set 5
                    end
                    global.get 1
                    i32.eqz
                    local.get 3
                    i32.const 9
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 5
                      i32.const 60
                      call $fn_503
                      i32.const 9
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
                      i32.const 4
                      i32.add
                      local.set 1
                      br 1 (;@8;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.const 8
                  i32.sub
                  local.tee 5
                  i32.load
                  i32.const 0
                  i32.le_s
                  local.tee 2
                  br_if 3 (;@4;)
                  local.get 1
                  i32.const 4
                  i32.sub
                  local.tee 2
                  i32.load8_u
                  i32.const 239
                  i32.and
                  local.set 9
                  local.get 2
                  local.get 9
                  i32.store8
                end
                global.get 1
                i32.eqz
                local.get 3
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  i32.const 61
                  call $fn_503
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.const 4
                  i32.add
                  local.set 2
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 2
              i32.store8 offset=104
              local.get 0
              i32.const 88
              i32.add
              local.set 5
            end
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                local.get 4
                i32.load
                local.tee 1
                i32.ne
                local.set 2
              end
              local.get 2
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.const 4
                  i32.sub
                  i32.load8_u
                  i32.const 15
                  i32.and
                  local.tee 2
                  i32.const 6
                  i32.gt_u
                  local.set 8
                  local.get 8
                  i32.const 1
                  local.get 2
                  i32.shl
                  i32.const 83
                  i32.and
                  i32.eqz
                  i32.or
                  local.set 2
                end
                i32.const 0
                local.get 12
                local.get 2
                global.get 1
                select
                local.tee 12
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                global.get 1
                select
                if  ;; label = @7
                  local.get 1
                  i32.load
                  local.tee 2
                  local.get 1
                  i32.load offset=4
                  local.tee 8
                  i32.store offset=4
                  local.get 8
                  local.get 2
                  i32.store
                  local.get 1
                  i32.const 0
                  i32.store
                  local.get 5
                  i32.load
                  local.tee 2
                  local.get 1
                  i32.store offset=4
                  local.get 1
                  local.get 5
                  i32.store offset=4
                  local.get 1
                  local.get 2
                  i32.store
                  local.get 5
                  local.get 1
                  i32.store
                  br 2 (;@5;)
                end
                local.get 12
                i32.eqz
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 1
                  local.get 1
                  i32.const 8
                  i32.sub
                  global.get 1
                  select
                  local.set 1
                  global.get 1
                  i32.eqz
                  local.get 3
                  i32.const 11
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    call $fn_767
                    i32.const 11
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 0
              i32.store8 offset=104
              local.get 0
              i32.const 16
              i32.add
              local.set 6
              local.get 0
              i32.load offset=92
              local.set 1
            end
            loop  ;; label = @5
              local.get 4
              local.get 1
              local.get 5
              i32.ne
              global.get 1
              select
              local.tee 4
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=4
                  local.set 4
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 1
                        i32.const 4
                        i32.sub
                        local.tee 2
                        i32.load8_u
                        local.tee 8
                        i32.const 15
                        i32.and
                        local.tee 9
                        br_table 1 (;@9;) 2 (;@8;) 0 (;@10;) 0 (;@10;) 2 (;@8;) 0 (;@10;) 2 (;@8;) 0 (;@10;)
                      end
                      i32.const 20369
                      i32.const 18527
                      i32.const 6386
                      i32.const 8127
                      call $host_b
                      unreachable
                    end
                    local.get 1
                    i32.load offset=8
                    i32.eqz
                    local.tee 9
                    br_if 0 (;@8;)
                    local.get 2
                    local.get 8
                    i32.const 224
                    i32.and
                    i32.store8
                    local.get 4
                    local.set 1
                    br 3 (;@5;)
                  end
                  local.get 0
                  i32.load offset=4
                  local.set 2
                  local.get 1
                  i32.const 8
                  i32.sub
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 3
                i32.const 12
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 6
                  local.get 1
                  local.get 2
                  call_indirect (type 0)
                  i32.const 12
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  local.set 1
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 5
              i32.store offset=92
              local.get 0
              local.get 0
              i32.const 88
              i32.add
              i32.store offset=88
              local.get 11
              i32.const 16
              i32.add
              global.set 0
              return
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 22086
            i32.const 18527
            i32.const 6328
            i32.const 11959
            call $host_b
            unreachable
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const 4
          i32.sub
          local.tee 9
          i32.load8_u
          i32.const 16
          i32.and
          i32.eqz
          local.set 5
        end
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.const 8
            i32.sub
            local.set 10
            local.get 1
            i32.load offset=4
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 3
          i32.const 13
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 10
            i32.const 62
            call $fn_503
            i32.const 13
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 9
            local.get 9
            i32.load8_u
            i32.const 16
            i32.or
            i32.store8
            local.get 10
            i32.load
            local.tee 9
            br_if 2 (;@2;)
            local.get 1
            i32.load
            local.tee 9
            local.get 1
            i32.load offset=4
            local.tee 10
            i32.store offset=4
            local.get 10
            local.get 9
            i32.store
            local.get 1
            i32.const 0
            i32.store
            local.get 6
            i32.load
            local.tee 9
            local.get 1
            i32.store offset=4
            local.get 1
            local.get 6
            i32.store offset=4
            local.get 1
            local.get 9
            i32.store
            local.get 6
            local.get 1
            i32.store
            br 2 (;@2;)
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 22347
        i32.const 18527
        i32.const 6293
        i32.const 13681
        call $host_b
        unreachable
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 5
    i32.store offset=16
    local.get 3
    local.get 6
    i32.store offset=20
    local.get 3
    local.get 16
    i64.store offset=24 align=4
    local.get 3
    local.get 8
    i32.store offset=32
    local.get 3
    local.get 9
    i32.store offset=36
    local.get 3
    local.get 10
    i32.store offset=40
    local.get 3
    local.get 11
    i32.store offset=44
    local.get 3
    local.get 12
    i32.store offset=48
    local.get 3
    local.get 13
    i32.store offset=52
    local.get 3
    local.get 14
    i32.store offset=56
    local.get 3
    local.get 15
    i32.store offset=60
    local.get 3
    local.get 7
    i32.store offset=64
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store)
  ;; Function 732
  (func $fn_732 (type 6) (param i32 i32 i32)
    (local i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 5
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
        local.set 4
      end
      loop  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.load16_u offset=48
          i32.lt_u
          local.set 5
        end
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.load offset=24
            local.get 3
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.set 5
          end
          local.get 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          i32.const 0
          global.get 1
          i32.eqz
          local.get 4
          i32.eqz
          i32.or
          select
          if  ;; label = @4
            local.get 0
            local.get 2
            local.get 5
            call $fn_748
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i32.const 1
            i32.add
            local.set 3
            br 2 (;@2;)
          end
        end
      end
      return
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 5
    i32.store offset=12
    local.get 4
    local.get 3
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 733
  (func $fn_733 (type 25) (param i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i64 i64 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=12 align=4
      local.set 2
      local.get 3
      i32.load offset=20
      local.set 4
      local.get 3
      i32.load offset=24
      local.set 6
      local.get 3
      i64.load offset=28 align=4
      local.set 7
      local.get 3
      i64.load offset=36 align=4
      local.set 8
      local.get 3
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
        local.tee 6
        global.set 0
        local.get 6
        local.get 1
        i64.store offset=8
        local.get 2
        i64.const -4294967296
        i64.ge_u
        local.set 4
      end
      block  ;; label = @2
        block  ;; label = @3
          local.get 4
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 5
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              i32.const 234
              local.get 2
              i32.const 0
              call $fn_25
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 7
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i64.const -4294967296
              i64.and
              local.tee 8
              i64.const 8589934592
              i64.eq
              local.get 8
              i64.const 12884901888
              i64.eq
              i32.or
              i32.eqz
              local.set 4
            end
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const -1
                local.set 4
                local.get 8
                i64.const 25769803776
                i64.eq
                br_if 4 (;@2;)
                local.get 6
                i32.const 8
                i32.add
                local.set 4
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 7
                local.get 2
                i32.const 1
                local.get 4
                call $fn_62
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_46
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 4
              end
              global.get 1
              i32.eqz
              br_if 3 (;@2;)
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_49
              local.tee 4
              br_if 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 17156
            i32.const 0
            call $fn_23
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const -1
            local.set 4
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call $fn_516
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 16
        i32.add
        global.set 0
        local.get 4
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i64.store offset=12 align=4
    local.get 3
    local.get 4
    i32.store offset=20
    local.get 3
    local.get 6
    i32.store offset=24
    local.get 3
    local.get 7
    i64.store offset=28 align=4
    local.get 3
    local.get 8
    i64.store offset=36 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i32.const 0)
  ;; Function 734
  (func $fn_734 (type 6) (param i32 i32 i32)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 2
      local.get 3
      i64.load offset=8 align=4
      local.set 5
      local.get 3
      i64.load offset=16 align=4
      local.set 6
      local.get 3
      i32.load offset=24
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
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 8
        i32.sub
        i64.load
        local.set 6
        local.get 1
        i32.const 16
        i32.sub
        local.tee 3
        i64.load
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 6
        i32.const 0
        call $fn_163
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
        local.get 3
        local.get 0
        local.get 2
        i32.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        i64.store
      end
      return
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    local.get 5
    i64.store offset=8 align=4
    local.get 1
    local.get 6
    i64.store offset=16 align=4
    local.get 1
    local.get 3
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store)
  ;; Function 735
  (func $fn_735 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64 i64 f64 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 84
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i64.load offset=16 align=4
      local.set 15
      local.get 3
      i64.load offset=24 align=4
      local.set 16
      local.get 3
      i64.load offset=32 align=4
      local.set 17
      local.get 3
      i32.load offset=40
      local.set 5
      local.get 3
      i32.load offset=44
      local.set 7
      local.get 3
      i64.load offset=48 align=4
      local.set 19
      local.get 3
      i32.load offset=56
      local.set 8
      local.get 3
      i32.load offset=60
      local.set 9
      local.get 3
      i32.load offset=64
      local.set 10
      local.get 3
      i32.load offset=68
      local.set 11
      local.get 3
      i32.load offset=72
      local.set 12
      local.get 3
      i32.load offset=76
      local.set 13
      local.get 3
      i32.load offset=80
      local.set 14
      local.get 3
      i32.load offset=4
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 8
        i32.sub
        local.tee 12
        i64.load
        local.set 15
        local.get 1
        i32.const 16
        i32.sub
        local.tee 8
        i64.load
        local.set 17
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 15
                i64.const 32
                i64.shr_u
                local.tee 16
                i32.wrap_i64
                local.tee 1
                i32.const 8
                i32.sub
                i32.const -17
                i32.lt_u
                local.set 4
                i32.const 8
                local.get 1
                local.get 4
                select
                local.tee 5
                i32.const 5
                i32.add
                local.set 9
                local.get 5
                i32.const 7
                i32.sub
                local.set 13
                local.get 5
                i32.const -9
                i32.ne
                local.set 14
                local.get 17
                i64.const 4294967295
                i64.and
                local.set 19
              end
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            loop  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 17
                                local.tee 16
                                i64.const 32
                                i64.shr_u
                                local.tee 17
                                i32.wrap_i64
                                local.tee 1
                                i32.const 8
                                i32.sub
                                i32.const -17
                                i32.lt_u
                                local.set 4
                                i32.const 8
                                local.get 1
                                local.get 4
                                select
                                local.tee 1
                                i32.const 9
                                i32.add
                                local.tee 10
                                i32.const 17
                                i32.gt_u
                                local.set 11
                                local.get 11
                                i32.const 1
                                local.get 10
                                i32.shl
                                i32.const 197121
                                i32.and
                                i32.eqz
                                i32.or
                                local.set 4
                              end
                              block  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 4
                                  br_if 1 (;@14;)
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        local.get 13
                                        br_table 2 (;@16;) 1 (;@17;) 0 (;@18;)
                                      end
                                      local.get 5
                                      i32.eqz
                                      local.tee 4
                                      br_if 0 (;@17;)
                                      local.get 14
                                      br_if 3 (;@14;)
                                    end
                                    local.get 1
                                    local.get 5
                                    i32.or
                                    br_if 0 (;@16;)
                                    local.get 15
                                    i32.wrap_i64
                                    local.get 16
                                    i32.wrap_i64
                                    i32.eq
                                    local.set 4
                                    br 14 (;@2;)
                                  end
                                  block  ;; label = @16
                                    block (result f64)  ;; label = @17
                                      block (result f64)  ;; label = @18
                                        local.get 1
                                        i32.const 8
                                        i32.eq
                                        local.tee 4
                                        if  ;; label = @19
                                          local.get 5
                                          i32.const 8
                                          i32.or
                                          i32.const 8
                                          i32.ne
                                          local.tee 1
                                          br_if 3 (;@16;)
                                          local.get 16
                                          i64.const 9221120279990763520
                                          i64.add
                                          f64.reinterpret_i64
                                          local.tee 20
                                          local.get 5
                                          i32.const 8
                                          i32.eq
                                          br_if 1 (;@18;)
                                          drop
                                          local.get 15
                                          i32.wrap_i64
                                          f64.convert_i32_s
                                          br 2 (;@17;)
                                        end
                                        local.get 5
                                        i32.const 8
                                        i32.ne
                                        local.tee 4
                                        local.get 1
                                        i32.or
                                        local.tee 1
                                        br_if 2 (;@16;)
                                        local.get 16
                                        i32.wrap_i64
                                        f64.convert_i32_s
                                      end
                                      local.set 20
                                      local.get 15
                                      i64.const 9221120279990763520
                                      i64.add
                                      f64.reinterpret_i64
                                    end
                                    local.set 21
                                    local.get 20
                                    local.get 21
                                    f64.eq
                                    local.set 4
                                    br 14 (;@2;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                local.get 6
                                i32.eqz
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  i32.const 167
                                  local.get 16
                                  local.get 15
                                  call $fn_713
                                  i32.const 0
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 4
                                end
                                global.get 1
                                i32.eqz
                                br_if 12 (;@2;)
                              end
                              local.get 4
                              local.get 1
                              local.get 5
                              i32.eq
                              global.get 1
                              select
                              local.tee 4
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                global.get 1
                                i32.eqz
                                local.get 6
                                i32.const 1
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 16
                                  local.get 15
                                  i32.const 0
                                  call $fn_163
                                  i32.const 1
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 4
                                end
                                global.get 1
                                i32.eqz
                                br_if 12 (;@2;)
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                i32.const 1
                                local.set 4
                                local.get 1
                                i32.const 3
                                i32.eq
                                local.get 5
                                i32.const 2
                                i32.eq
                                i32.and
                                local.get 5
                                i32.const 3
                                i32.eq
                                local.get 1
                                i32.const 2
                                i32.eq
                                i32.and
                                i32.or
                                br_if 12 (;@2;)
                                local.get 1
                                i32.const 5
                                i32.add
                                local.tee 4
                                i32.const -2
                                i32.ge_u
                                local.set 7
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 7
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 7
                                    local.get 9
                                    i32.const -2
                                    i32.ge_u
                                    global.get 1
                                    select
                                    local.tee 7
                                    global.get 1
                                    i32.const 2
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      global.get 1
                                      i32.eqz
                                      local.get 6
                                      i32.const 2
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 16
                                        local.get 15
                                        i32.const 0
                                        call $fn_163
                                        i32.const 2
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 4
                                      end
                                      global.get 1
                                      i32.eqz
                                      br_if 15 (;@2;)
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      block  ;; label = @18
                                        local.get 5
                                        i32.const 1
                                        i32.add
                                        local.tee 7
                                        br_table 10 (;@8;) 3 (;@15;) 6 (;@12;) 12 (;@6;) 12 (;@6;) 12 (;@6;) 12 (;@6;) 12 (;@6;) 3 (;@15;) 3 (;@15;) 0 (;@18;)
                                      end
                                      local.get 5
                                      i32.const -9
                                      i32.eq
                                      local.tee 7
                                      br_if 2 (;@15;)
                                      br 11 (;@6;)
                                    end
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 9
                                    i32.const -2
                                    i32.lt_u
                                    local.tee 7
                                    br_if 2 (;@14;)
                                    local.get 19
                                    local.set 17
                                    block  ;; label = @17
                                      local.get 1
                                      i32.const 1
                                      i32.add
                                      local.tee 7
                                      br_table 7 (;@10;) 2 (;@15;) 4 (;@13;) 11 (;@6;) 11 (;@6;) 11 (;@6;) 11 (;@6;) 11 (;@6;) 2 (;@15;) 2 (;@15;) 0 (;@17;)
                                    end
                                    local.get 1
                                    i32.const -9
                                    i32.ne
                                    local.tee 7
                                    br_if 10 (;@6;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 7
                                  i32.eq
                                  local.get 1
                                  i32.const -9
                                  i32.eq
                                  i32.or
                                  local.get 5
                                  i32.const -9
                                  i32.eq
                                  i32.or
                                  i32.eqz
                                  local.tee 7
                                  local.get 5
                                  i32.const 7
                                  i32.ne
                                  i32.and
                                  i32.eqz
                                  local.set 1
                                end
                                block  ;; label = @15
                                  local.get 1
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    block  ;; label = @17
                                      local.get 1
                                      local.get 4
                                      i32.const -2
                                      i32.ge_u
                                      global.get 1
                                      select
                                      local.tee 1
                                      global.get 1
                                      i32.const 2
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        global.get 1
                                        i32.eqz
                                        local.get 6
                                        i32.const 3
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 0
                                          local.get 16
                                          call $fn_330
                                          i32.const 3
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                          local.set 16
                                        end
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 16
                                          i64.const 32
                                          i64.shr_u
                                          local.tee 17
                                          i64.const 4294967287
                                          i64.eq
                                          local.tee 1
                                          br_if 4 (;@15;)
                                          local.get 17
                                          i32.wrap_i64
                                          i32.const 7
                                          i32.ne
                                          local.tee 1
                                          br_if 2 (;@17;)
                                          br 4 (;@15;)
                                        end
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 6
                                      i32.const 4
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 15
                                        call $fn_330
                                        i32.const 4
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                        local.set 15
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 15
                                        i64.const 32
                                        i64.shr_u
                                        local.tee 17
                                        i64.const 4294967287
                                        i64.eq
                                        local.set 4
                                        local.get 4
                                        local.get 17
                                        i32.wrap_i64
                                        i32.const 7
                                        i32.eq
                                        i32.or
                                        local.tee 1
                                        br_if 3 (;@15;)
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 6
                                    i32.const 5
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 16
                                      call $fn_20
                                      i32.const 5
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 6
                                    i32.const 6
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      local.get 15
                                      call $fn_20
                                      i32.const 6
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      i32.const 0
                                      local.set 4
                                      br 15 (;@2;)
                                    end
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 6
                                  i32.const 7
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 16
                                    call $fn_111
                                    i32.const 7
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 16
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 16
                                    i64.const -4294967296
                                    i64.and
                                    local.tee 17
                                    i64.const 25769803776
                                    i64.eq
                                    local.tee 1
                                    br_if 12 (;@4;)
                                    local.get 16
                                    local.set 17
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 6
                                  i32.const 8
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    local.get 15
                                    call $fn_111
                                    i32.const 8
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 15
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 15
                                    i64.const -4294967296
                                    i64.and
                                    local.tee 19
                                    i64.const 25769803776
                                    i64.eq
                                    local.tee 1
                                    br_if 13 (;@3;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                local.get 6
                                i32.const 9
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 16
                                  local.get 15
                                  i32.const 0
                                  call $fn_163
                                  i32.const 9
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 4
                                end
                                global.get 1
                                i32.eqz
                                br_if 12 (;@2;)
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 19
                                local.set 17
                                local.get 1
                                i32.const 1
                                i32.eq
                                local.tee 4
                                br_if 1 (;@13;)
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 5
                              i32.const 1
                              i32.ne
                              local.tee 4
                              br_if 2 (;@11;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 15
                            i64.const 4294967295
                            i64.and
                            local.set 15
                            local.get 16
                            local.set 17
                            br 7 (;@5;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 1
                          i32.const -1
                          i32.ne
                          local.tee 4
                          br_if 2 (;@9;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        i32.const -1
                        local.set 1
                        local.get 5
                        i32.const 9
                        i32.add
                        local.tee 4
                        i32.const 17
                        i32.gt_u
                        local.tee 7
                        br_if 4 (;@6;)
                        i32.const 1
                        local.get 4
                        i32.shl
                        i32.const 197135
                        i32.and
                        local.tee 4
                        br_if 3 (;@7;)
                        br 4 (;@6;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 5
                      i32.const -1
                      i32.ne
                      local.tee 4
                      br_if 3 (;@6;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const -1
                    local.set 5
                    local.get 11
                    i32.const 1
                    local.get 10
                    i32.shl
                    i32.const 197135
                    i32.and
                    i32.eqz
                    i32.or
                    local.tee 4
                    br_if 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 16
                  i32.const 2
                  call $fn_182
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 17
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 17
                  i64.const -4294967296
                  i64.and
                  local.tee 16
                  i64.const 25769803776
                  i64.eq
                  local.tee 1
                  br_if 3 (;@4;)
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 15
                  i32.const 2
                  call $fn_182
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 15
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 15
                  i64.const -4294967296
                  i64.and
                  local.tee 16
                  i64.const 25769803776
                  i64.ne
                  local.tee 1
                  br_if 2 (;@5;)
                  br 4 (;@3;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              block (result i32)  ;; label = @6
                block  ;; label = @7
                  local.get 16
                  i64.const -4294967296
                  i64.lt_u
                  br_if 0 (;@7;)
                  local.get 16
                  i32.wrap_i64
                  i32.load16_s offset=4
                  i32.const 0
                  i32.ge_s
                  br_if 0 (;@7;)
                  i32.const 1
                  local.get 5
                  i32.const -2
                  i32.and
                  i32.const 2
                  i32.eq
                  br_if 1 (;@6;)
                  drop
                end
                local.get 15
                i64.const -4294967296
                i64.ge_u
                if (result i32)  ;; label = @7
                  local.get 15
                  i32.wrap_i64
                  i32.load16_s offset=4
                  i32.const 0
                  i32.lt_s
                else
                  i32.const 0
                end
                local.get 1
                i32.const -2
                i32.and
                i32.const 2
                i32.eq
                i32.and
              end
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 12
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 16
              call $fn_20
              i32.const 12
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 13
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 15
              call $fn_20
              i32.const 13
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          local.get 17
          local.get 15
          global.get 1
          select
          local.set 17
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 14
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 17
          call $fn_20
          i32.const 14
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          i64.const 12884901888
          i64.store
          local.get 12
          i64.const 12884901888
          i64.store
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        local.get 2
        local.get 4
        i32.ne
        i64.extend_i32_u
        i64.const 4294967296
        i64.or
        i64.store
        i32.const 0
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 15
    i64.store offset=16 align=4
    local.get 3
    local.get 16
    i64.store offset=24 align=4
    local.get 3
    local.get 17
    i64.store offset=32 align=4
    local.get 3
    local.get 5
    i32.store offset=40
    local.get 3
    local.get 7
    i32.store offset=44
    local.get 3
    local.get 19
    i64.store offset=48 align=4
    local.get 3
    local.get 8
    i32.store offset=56
    local.get 3
    local.get 9
    i32.store offset=60
    local.get 3
    local.get 10
    i32.store offset=64
    local.get 3
    local.get 11
    i32.store offset=68
    local.get 3
    local.get 12
    i32.store offset=72
    local.get 3
    local.get 13
    i32.store offset=76
    local.get 3
    local.get 14
    i32.store offset=80
    global.get 2
    global.get 2
    i32.load
    i32.const 84
    i32.add
    i32.store
    i32.const 0)
  ;; Function 736
  (func $fn_736 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i64.load offset=12 align=4
      local.set 6
      local.get 3
      i32.load offset=20
      local.set 4
      local.get 3
      i32.load offset=4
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
        local.get 1
        i32.const 8
        i32.sub
        local.tee 4
        i64.load
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        call $fn_111
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        if  ;; label = @3
          local.get 4
          i64.const 12884901888
          i64.store
          i32.const -1
          return
        end
        local.get 4
        local.get 6
        i64.store
        local.get 6
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 6
          i32.wrap_i64
          local.tee 4
          i32.load
          i32.const 1
          i32.add
          local.set 3
          local.get 4
          local.get 3
          i32.store
        end
        local.get 1
        local.get 6
        i64.store
        local.get 2
        i32.const 2
        i32.sub
        local.set 2
        local.get 1
        i32.const 8
        i32.add
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        call $fn_248
        i32.const 1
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
        local.get 0
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 6
    i64.store offset=12 align=4
    local.get 3
    local.get 4
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 737
  (func $fn_737 (type 14) (param i32 i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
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
      local.tee 8
      i32.load
      local.set 0
      local.get 8
      i32.load offset=8
      local.set 5
      local.get 8
      i32.load offset=12
      local.set 7
      local.get 8
      i32.load offset=4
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
        local.set 3
      end
      local.get 4
      local.get 2
      i64.const -4294967296
      i64.and
      i64.const -30064771072
      i64.ne
      global.get 1
      select
      local.set 4
      block  ;; label = @2
        global.get 1
        if (result i32)  ;; label = @3
          local.get 4
        else
          local.get 4
          br_if 1 (;@2;)
          local.get 2
          i32.wrap_i64
          local.tee 5
          i32.load offset=4
          i32.const 2147483647
          i32.and
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load
            i32.const 1
            i32.ne
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=16
            i32.load offset=12
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 3
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 1
            local.get 0
            call_indirect (type 4)
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 0
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=4
            local.tee 4
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 5
              i32.load offset=4
              local.tee 6
              local.get 4
              i32.add
              i32.const 1
              i32.shl
              i32.const 16
              i32.add
              local.get 0
              i32.gt_u
              br_if 3 (;@2;)
              i32.const 0
              local.set 0
              local.get 6
              i32.const 0
              i32.ge_s
              if  ;; label = @6
                local.get 1
                i32.const 16
                i32.add
                local.set 9
                local.get 5
                i32.const 16
                i32.add
                local.set 8
                i32.const 1
                local.set 7
                loop  ;; label = @7
                  local.get 6
                  i32.const 2147483647
                  i32.and
                  local.get 0
                  i32.le_u
                  br_if 5 (;@2;)
                  local.get 0
                  local.get 8
                  i32.add
                  i32.load8_u
                  local.set 6
                  local.get 1
                  local.get 4
                  i32.const 1
                  i32.add
                  i32.const -2147483648
                  i32.or
                  local.tee 3
                  i32.store offset=4
                  local.get 9
                  local.get 4
                  i32.const 1
                  i32.shl
                  i32.add
                  local.get 6
                  i32.store16
                  local.get 0
                  i32.const 1
                  i32.add
                  local.set 0
                  local.get 5
                  i32.load offset=4
                  local.set 6
                  local.get 3
                  local.set 4
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 6
              i32.const 2147483647
              i32.and
              i32.const 1
              i32.shl
              local.tee 0
              if  ;; label = @6
                local.get 4
                i32.const 2147483647
                i32.and
                i32.const 1
                i32.shl
                local.get 1
                i32.add
                i32.const 16
                i32.add
                local.get 5
                i32.const 16
                i32.add
                local.get 0
                memory.copy
              end
              local.get 1
              local.get 4
              local.get 5
              i32.load offset=4
              i32.add
              i32.const -2147483648
              i32.or
              i32.store offset=4
              i32.const 1
              return
            end
            local.get 5
            i32.load offset=4
            local.tee 6
            i32.const 0
            i32.lt_s
            local.get 4
            local.get 6
            i32.add
            i32.const 17
            i32.add
            local.get 0
            i32.gt_u
            i32.or
            br_if 2 (;@2;)
            local.get 1
            i32.const 16
            i32.add
            local.set 3
            local.get 6
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.add
              local.get 5
              i32.const 16
              i32.add
              local.tee 7
              local.get 6
              memory.copy
            end
            local.get 1
            local.get 4
            local.get 5
            i32.load offset=4
            i32.const 2147483647
            i32.and
            i32.add
            local.tee 0
            i32.store offset=4
            local.get 0
            local.get 3
            i32.add
            i32.const 0
            i32.store8
          end
        end
        local.get 7
        i32.const 1
        global.get 1
        select
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 5
    i32.store offset=8
    local.get 3
    local.get 7
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 738
  (func $fn_738 (type 3) (param i32 i32) (result i32)
    (local i64 i64 i64 i64 i64 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 68
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i64.load offset=8 align=4
      local.set 2
      local.get 7
      i32.load offset=16
      local.set 8
      local.get 7
      i32.load offset=20
      local.set 9
      local.get 7
      i64.load offset=24 align=4
      local.set 3
      local.get 7
      i32.load offset=32
      local.set 11
      local.get 7
      i64.load offset=36 align=4
      local.set 4
      local.get 7
      i32.load offset=44
      local.set 12
      local.get 7
      i64.load offset=48 align=4
      local.set 6
      local.get 7
      i32.load offset=56
      local.set 13
      local.get 7
      i32.load offset=60
      local.set 14
      local.get 7
      i32.load offset=64
      local.set 15
      local.get 7
      i32.load offset=4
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
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 11
        global.set 0
        local.get 1
        i32.const 8
        i32.sub
        local.tee 15
        i64.load
        local.tee 2
        i64.const 32
        i64.shr_u
        i32.wrap_i64
        local.tee 8
        i32.const 8
        i32.sub
        i32.const -17
        i32.lt_u
        local.set 9
        i32.const 8
        local.get 8
        local.get 9
        select
        local.set 9
        local.get 1
        i32.const 16
        i32.sub
        local.tee 12
        i64.load
        local.tee 3
        i64.const 32
        i64.shr_u
        local.tee 4
        i32.wrap_i64
        local.tee 1
        i32.const 8
        i32.sub
        i32.const -17
        i32.lt_u
        local.set 8
        local.get 9
        i32.const 8
        i32.ne
        local.tee 13
        i32.const 8
        local.get 1
        local.get 8
        select
        local.tee 1
        i32.const 8
        i32.ne
        i32.or
        i32.eqz
        local.set 8
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 8
                if  ;; label = @7
                  local.get 12
                  i64.const -42949672960
                  local.get 3
                  i64.const 9221120279990763520
                  i64.add
                  f64.reinterpret_i64
                  local.get 2
                  i64.const 9221120279990763520
                  i64.add
                  f64.reinterpret_i64
                  f64.add
                  i64.reinterpret_f64
                  local.tee 2
                  i64.const 9221120279990763520
                  i64.sub
                  local.get 2
                  i64.const 9223372036854775807
                  i64.and
                  i64.const 9218868437227405312
                  i64.gt_u
                  local.tee 0
                  select
                  local.tee 2
                  i64.store
                  br 2 (;@5;)
                end
                local.get 9
                i32.const 7
                i32.ne
                local.tee 13
                local.get 1
                i32.const 7
                i32.ne
                i32.or
                i32.eqz
                local.set 8
              end
              local.get 8
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i64.extend32_s
                  local.get 3
                  i64.extend32_s
                  i64.add
                  local.tee 2
                  i64.const 2147483648
                  i64.add
                  local.tee 3
                  i64.const 4294967295
                  i64.le_u
                  local.tee 1
                  if  ;; label = @8
                    local.get 12
                    local.get 2
                    i64.const 4294967295
                    i64.and
                    i64.const 30064771072
                    i64.or
                    local.tee 2
                    i64.store
                    br 3 (;@5;)
                  end
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  call $fn_519
                  i32.const 0
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 0
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.eqz
                  local.tee 1
                  br_if 4 (;@3;)
                  local.get 12
                  local.get 0
                  i64.extend_i32_u
                  i64.const -38654705664
                  i64.or
                  local.tee 2
                  i64.store
                  br 2 (;@5;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                i32.const -1
                i32.ne
                local.tee 13
                local.get 1
                i32.const -1
                i32.ne
                i32.and
                local.set 8
              end
              local.get 14
              local.get 8
              global.get 1
              select
              local.tee 14
              i32.eqz
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 10
                i32.const 1
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  i32.const 2
                  call $fn_182
                  i32.const 1
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i64.const -4294967296
                  i64.and
                  local.tee 4
                  i64.const 25769803776
                  i64.eq
                  local.tee 1
                  br_if 3 (;@4;)
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  i32.const 2
                  call $fn_182
                  i32.const 2
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i64.const -4294967296
                  i64.and
                  local.tee 4
                  i64.const 25769803776
                  i64.eq
                  local.set 1
                end
                local.get 1
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 3
                    call $fn_20
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 4 (;@3;)
                end
                global.get 1
                if (result i32)  ;; label = @7
                  local.get 1
                else
                  local.get 2
                  i64.const 32
                  i64.shr_u
                  i32.wrap_i64
                  local.tee 1
                  i32.const 8
                  i32.sub
                  i32.const -17
                  i32.lt_u
                  local.set 9
                  i32.const 8
                  local.get 1
                  local.get 9
                  select
                  local.set 9
                  local.get 3
                  i64.const 32
                  i64.shr_u
                  local.tee 4
                  i32.wrap_i64
                  local.tee 1
                  i32.const 8
                  i32.sub
                  i32.const -17
                  i32.lt_u
                  local.set 8
                  i32.const 8
                  local.get 1
                  local.get 8
                  select
                end
                local.set 1
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                i32.const 5
                i32.add
                i32.const -2
                i32.lt_u
                local.tee 9
                local.get 1
                i32.const 5
                i32.add
                i32.const -3
                i32.le_u
                i32.and
                i32.eqz
                local.set 1
              end
              local.get 1
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 10
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 3
                  local.get 2
                  call $fn_280
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  local.get 2
                  i64.store
                  i32.const 0
                  local.set 1
                  local.get 2
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.ne
                  br_if 5 (;@2;)
                  br 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              local.get 10
              i32.const 5
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                call $fn_111
                i32.const 5
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 4
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 4
                i64.const -4294967296
                i64.and
                local.tee 3
                i64.const 25769803776
                i64.eq
                local.tee 1
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              local.get 10
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                call $fn_111
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 6
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 6
                i64.const -4294967296
                i64.and
                local.tee 2
                i64.const 25769803776
                i64.eq
                local.set 1
              end
              local.get 1
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 10
                i32.const 7
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  call $fn_20
                  i32.const 7
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 4
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 1
                i32.const 8
                i32.sub
                i32.const -17
                i32.lt_u
                local.set 9
                i32.const 8
                local.get 1
                local.get 9
                select
                local.set 8
                local.get 6
                i64.const 32
                i64.shr_u
                i32.wrap_i64
                local.tee 1
                i32.const 8
                i32.sub
                i32.const -17
                i32.lt_u
                local.set 9
                local.get 8
                i32.const 8
                local.get 1
                local.get 9
                select
                local.tee 1
                i32.or
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  block (result i64)  ;; label = @8
                    local.get 6
                    i64.extend32_s
                    local.get 4
                    i64.extend32_s
                    i64.add
                    local.tee 2
                    i64.const 2147483648
                    i64.add
                    i64.const 4294967295
                    i64.le_u
                    local.tee 0
                    if  ;; label = @9
                      local.get 2
                      i64.const 4294967295
                      i64.and
                      br 1 (;@8;)
                    end
                    i64.const -42949672960
                    local.get 2
                    f64.convert_i64_s
                    i64.reinterpret_f64
                    local.tee 2
                    i64.const 9221120279990763520
                    i64.sub
                    local.get 2
                    i64.const 9223372036854775807
                    i64.and
                    i64.const 9218868437227405312
                    i64.gt_u
                    local.tee 0
                    select
                  end
                  local.tee 2
                  i64.store
                  br 2 (;@5;)
                end
                local.get 8
                i32.const 7
                i32.ne
                local.get 8
                i32.const -9
                i32.ne
                i32.and
                local.set 9
                local.get 9
                local.get 1
                i32.const 7
                i32.ne
                local.tee 8
                local.get 1
                i32.const -9
                i32.ne
                i32.and
                i32.or
                i32.eqz
                local.set 1
              end
              local.get 1
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  i32.wrap_i64
                  local.set 9
                  local.get 6
                  i32.wrap_i64
                  local.set 8
                  i32.const 0
                  local.set 1
                  local.get 3
                  i64.const 30064771072
                  i64.eq
                  if (result i32)  ;; label = @8
                    local.get 11
                    local.get 9
                    i32.store offset=24
                    local.get 11
                    i64.const 4294967296
                    i64.store offset=16 align=4
                    local.get 11
                    i32.const 16
                    i32.add
                  else
                    local.get 9
                  end
                  local.set 13
                  local.get 2
                  i64.const 30064771072
                  i64.eq
                  if (result i32)  ;; label = @8
                    local.get 11
                    local.get 8
                    i32.store offset=8
                    local.get 11
                    i64.const 4294967296
                    i64.store align=4
                    local.get 11
                  else
                    local.get 8
                  end
                  local.set 9
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 13
                  local.get 9
                  i32.const 0
                  call $fn_343
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 8
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 4
                  call $fn_20
                  i32.const 9
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  call $fn_20
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                local.get 8
                i32.or
                i32.eqz
                br_if 3 (;@3;)
                global.get 1
                i32.eqz
                local.get 10
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 8
                  call $fn_195
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 2
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 12
                  local.get 2
                  i64.store
                  br 5 (;@2;)
                end
              end
              local.get 1
              local.get 11
              i32.const 16
              i32.add
              global.get 1
              select
              local.set 1
              global.get 1
              i32.eqz
              local.get 10
              i32.const 12
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                local.get 4
                call $fn_105
                i32.const 12
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              local.get 1
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                local.get 10
                i32.const 13
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  call $fn_20
                  i32.const 13
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              local.get 10
              i32.const 14
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 11
                local.get 6
                call $fn_105
                i32.const 14
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 0
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                br_if 3 (;@3;)
                local.get 12
                i64.const -42949672960
                local.get 11
                f64.load offset=16
                local.get 11
                f64.load
                f64.add
                i64.reinterpret_f64
                local.tee 2
                i64.const 9221120279990763520
                i64.sub
                local.get 2
                i64.const 9223372036854775807
                i64.and
                i64.const 9218868437227405312
                i64.gt_u
                local.tee 0
                select
                local.tee 2
                i64.store
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 1
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 10
          i32.const 15
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            call $fn_20
            i32.const 15
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 12
          i64.const 12884901888
          i64.store
          local.get 15
          i64.const 12884901888
          i64.store
          i32.const -1
          local.set 1
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 11
        i32.const 32
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 7
    global.get 2
    i32.load
    local.get 7
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 7
    local.get 0
    i32.store
    local.get 7
    local.get 1
    i32.store offset=4
    local.get 7
    local.get 2
    i64.store offset=8 align=4
    local.get 7
    local.get 8
    i32.store offset=16
    local.get 7
    local.get 9
    i32.store offset=20
    local.get 7
    local.get 3
    i64.store offset=24 align=4
    local.get 7
    local.get 11
    i32.store offset=32
    local.get 7
    local.get 4
    i64.store offset=36 align=4
    local.get 7
    local.get 12
    i32.store offset=44
    local.get 7
    local.get 6
    i64.store offset=48 align=4
    local.get 7
    local.get 13
    i32.store offset=56
    local.get 7
    local.get 14
    i32.store offset=60
    local.get 7
    local.get 15
    i32.store offset=64
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store
    i32.const 0)
  ;; Function 739
  (func $fn_739 (type 41) (param i32 i64 i64 i64 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 76
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i64.load offset=12 align=4
      local.set 2
      local.get 5
      i64.load offset=20 align=4
      local.set 3
      local.get 5
      i32.load offset=28
      local.set 4
      local.get 5
      i32.load offset=32
      local.set 6
      local.get 5
      i32.load offset=36
      local.set 7
      local.get 5
      i32.load offset=40
      local.set 8
      local.get 5
      i32.load offset=44
      local.set 9
      local.get 5
      i32.load offset=48
      local.set 11
      local.get 5
      i32.load offset=52
      local.set 12
      local.get 5
      i32.load offset=56
      local.set 13
      local.get 5
      i32.load offset=60
      local.set 14
      local.get 5
      i32.load offset=64
      local.set 15
      local.get 5
      i32.load offset=68
      local.set 16
      local.get 5
      i32.load offset=72
      local.set 17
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
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 48
        i32.sub
        local.tee 9
        global.set 0
        local.get 2
        i64.const -4294967296
        i64.lt_u
        local.set 8
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          br_if 1 (;@2;)
          i32.const 19
          local.set 8
          block  ;; label = @4
            local.get 2
            i32.wrap_i64
            local.tee 12
            i32.load8_u offset=5
            i32.const 4
            i32.and
            i32.eqz
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=16
            i32.load offset=68
            local.get 12
            i32.load16_u offset=6
            i32.const 24
            i32.mul
            i32.add
            i32.load offset=20
            local.tee 6
            i32.eqz
            br_if 0 (;@4;)
            i32.const 3
            i32.const 19
            local.get 6
            i32.load offset=4
            select
            local.set 8
          end
          local.get 9
          i32.const 40
          i32.add
          local.set 7
          local.get 9
          i32.const 44
          i32.add
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 10
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          local.get 7
          local.get 12
          local.get 8
          call $fn_120
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          if  ;; label = @4
            i32.const -1
            local.set 6
            br 2 (;@2;)
          end
          local.get 3
          i32.wrap_i64
          local.tee 15
          i32.eqz
          local.tee 6
          local.get 3
          i64.const -4294967296
          i64.lt_u
          local.tee 7
          i32.or
          local.set 16
          local.get 9
          i32.load offset=44
          local.set 11
          local.get 9
          i32.load offset=40
          local.set 14
          local.get 8
          i32.const 15
          i32.gt_u
          local.set 17
          i32.const 0
          local.set 8
        end
        block  ;; label = @3
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              local.get 14
              i32.eq
              local.tee 6
              if  ;; label = @6
                i32.const 0
                local.set 6
                br 3 (;@3;)
              end
            end
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 16
                    br_if 1 (;@7;)
                    local.get 11
                    local.get 8
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.load offset=4
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 1
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    i32.const 0
                    local.get 15
                    local.get 6
                    call $fn_75
                    i32.const 1
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.eqz
                    local.tee 7
                    br_if 1 (;@7;)
                    local.get 6
                    i32.const 0
                    i32.ge_s
                    local.tee 6
                    br_if 2 (;@6;)
                    br 3 (;@5;)
                  end
                end
                local.get 6
                local.get 17
                i32.eqz
                global.get 1
                select
                local.tee 6
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 9
                    i32.const 8
                    i32.add
                    local.set 7
                    local.get 11
                    local.get 8
                    i32.const 3
                    i32.shl
                    i32.add
                    i32.load offset=4
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    local.get 12
                    local.get 6
                    call $fn_75
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 0
                    i32.lt_s
                    local.tee 13
                    br_if 3 (;@5;)
                    local.get 6
                    i32.eqz
                    local.tee 6
                    br_if 2 (;@6;)
                    local.get 9
                    i32.load offset=8
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 3
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 7
                    call $fn_79
                    i32.const 3
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 6
                    i32.const 4
                    i32.and
                    i32.eqz
                    local.tee 6
                    br_if 2 (;@6;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 11
                  local.get 8
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 7
                  i32.load offset=4
                  local.set 13
                  i32.const -1
                  local.set 6
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  local.get 13
                  local.get 2
                  i32.const 0
                  call $fn_25
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i64.const -4294967296
                  i64.and
                  i64.const 25769803776
                  i64.eq
                  local.tee 13
                  br_if 4 (;@3;)
                  local.get 7
                  i32.load offset=4
                  local.set 7
                end
                block  ;; label = @7
                  local.get 4
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    local.get 10
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      local.get 7
                      local.get 3
                      call $fn_60
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 7
                    end
                    global.get 1
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 6
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    local.get 7
                    local.get 3
                    i32.const 7
                    call $fn_31
                    i32.const 6
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 7
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  i32.const 0
                  i32.lt_s
                  local.tee 7
                  br_if 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 8
                i32.const 1
                i32.add
                local.set 8
                br 2 (;@4;)
              end
            end
          end
          local.get 6
          i32.const -1
          global.get 1
          select
          local.set 6
        end
        global.get 1
        i32.eqz
        local.get 10
        i32.const 7
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 11
          local.get 14
          call $fn_89
          i32.const 7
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
        local.get 9
        i32.const 48
        i32.add
        global.set 0
        local.get 6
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
    i64.store offset=12 align=4
    local.get 5
    local.get 3
    i64.store offset=20 align=4
    local.get 5
    local.get 4
    i32.store offset=28
    local.get 5
    local.get 6
    i32.store offset=32
    local.get 5
    local.get 7
    i32.store offset=36
    local.get 5
    local.get 8
    i32.store offset=40
    local.get 5
    local.get 9
    i32.store offset=44
    local.get 5
    local.get 11
    i32.store offset=48
    local.get 5
    local.get 12
    i32.store offset=52
    local.get 5
    local.get 13
    i32.store offset=56
    local.get 5
    local.get 14
    i32.store offset=60
    local.get 5
    local.get 15
    i32.store offset=64
    local.get 5
    local.get 16
    i32.store offset=68
    local.get 5
    local.get 17
    i32.store offset=72
    global.get 2
    global.get 2
    i32.load
    i32.const 76
    i32.add
    i32.store
    i32.const 0)
  ;; Function 740
  ;; Initial table slot: 55
  (func $fn_740 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i64 i64)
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
      local.set 7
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
        local.set 6
      end
      block  ;; label = @2
        local.get 2
        local.get 4
        i32.const 4
        i32.and
        global.get 1
        select
        local.tee 2
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          i32.const 46
          global.get 1
          select
          local.set 2
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $via_QTS_Dump_86
            i32.const 0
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
        local.get 2
        i32.const 45
        global.get 1
        select
        local.set 2
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_39
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.const 1
          global.get 1
          if (result i32)  ;; label = @4
            local.get 3
          else
            local.get 1
            i64.const -4294967296
            i64.and
            local.tee 7
            i64.const 25769803776
            i64.eq
          end
          select
          i32.eqz
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 6
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            call $fn_137
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 7
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            i64.const 25769803776
            i64.eq
            local.tee 2
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 16
            call $fn_40
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.const 1
          local.get 2
          select
          i32.eqz
          if  ;; label = @4
            local.get 2
            i32.const 0
            i32.store offset=12
            local.get 2
            local.get 4
            i32.const 3
            i32.and
            i32.store offset=8
            local.get 2
            local.get 1
            i64.store
            local.get 7
            i64.const -4294967296
            i64.lt_u
            br_if 2 (;@2;)
            local.get 7
            i32.wrap_i64
            local.get 2
            i32.store offset=32
            br 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_20
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        local.get 6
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
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 25769803776
          return
        end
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
    local.get 4
    i32.store offset=20
    local.get 5
    local.get 7
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 741
  (func $fn_741 (type 13) (param i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=8
      local.set 3
      local.get 2
      i64.load offset=12 align=4
      local.set 5
      local.get 2
      i32.load offset=4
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
      local.get 4
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_52
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      local.get 3
      local.get 1
      i32.const 0
      i32.lt_s
      global.get 1
      select
      local.set 3
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=16
          i32.load offset=56
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 3
          i32.load offset=8
          local.tee 1
          i32.const -1073741824
          i32.ge_s
          local.get 1
          i32.const 1073741823
          i32.and
          i32.const 1073741823
          i32.ne
          local.get 1
          i32.const -1073741825
          i32.gt_u
          i32.and
          i32.eqz
          i32.and
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=4
          i32.const -2147483648
          i32.eq
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 19097
          local.get 5
          i32.const 19095
          call $fn_199
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 5
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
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
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    local.get 5
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 742
  (func $fn_742 (type 25) (param i32 i64 i64) (result i32)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i64.load offset=12 align=4
      local.set 2
      local.get 3
      i32.load offset=20
      local.set 4
      local.get 3
      i32.load offset=24
      local.set 5
      local.get 3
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
        local.set 6
      end
      local.get 4
      local.get 1
      i64.const -4294967296
      i64.lt_u
      global.get 1
      select
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            br_if 1 (;@3;)
            local.get 1
            call $fn_724
            local.tee 4
            br_if 1 (;@3;)
            i32.const -1
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            call $fn_50
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          global.get 1
          local.get 4
          i32.or
          i32.eqz
          br_if 1 (;@2;)
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            call $fn_741
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            call $fn_26
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 2
          i64.const 25769803776
          i64.eq
          i32.and
          br_if 1 (;@2;)
          global.get 1
          i32.eqz
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 58
            local.get 2
            i32.const 1
            call $fn_31
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 0
          i32.const 0
          i32.lt_s
          i32.and
          br_if 1 (;@2;)
        end
        local.get 5
        i32.const 0
        global.get 1
        select
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i64.store offset=12 align=4
    local.get 3
    local.get 4
    i32.store offset=20
    local.get 3
    local.get 5
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
  ;; Function 743
  (func $fn_743 (type 20) (param i32 i64 i32) (result i32)
    (local i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i64.load offset=16 align=4
      local.set 6
      local.get 3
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
      local.get 5
      local.get 2
      i32.eqz
      local.get 1
      i64.const -4294967296
      i64.lt_u
      i32.or
      global.get 1
      select
      local.set 5
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          br_if 1 (;@2;)
          local.get 1
          call $fn_724
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          call $fn_52
          i32.const 0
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
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 58
          local.get 6
          i32.const 1
          call $fn_31
          i32.const 1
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
          local.get 0
          i32.const 0
          i32.ge_s
          br_if 1 (;@2;)
          i32.const -1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 0
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 6
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 744
  (func $fn_744 (type 0) (param i32 i32)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=4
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
        local.get 2
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 5078
        call $fn_149
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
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
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store)
  ;; Function 745
  (func $fn_745 (type 17) (param i32 i64 i32) (result i64)
    (local i32 i32 i32 i64 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 4
      local.get 3
      i64.load offset=20 align=4
      local.set 6
      local.get 3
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
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 109
        local.get 1
        i32.const 0
        call $fn_25
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      block  ;; label = @2
        local.get 4
        local.get 6
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.ne
        global.get 1
        select
        local.tee 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            call $fn_46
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
          local.get 5
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 68
            local.get 1
            i32.const 0
            call $fn_25
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 1
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.ne
          i32.and
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 0
          local.set 4
          i64.const 25769803776
          local.set 1
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 4
        i32.store
        local.get 1
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 4
    i32.store offset=16
    local.get 3
    local.get 6
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
  ;; Function 746
  (func $fn_746 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i64 i64 i64)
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
      i32.load offset=4
      local.set 1
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i64.load offset=12 align=4
      local.set 6
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 7
      local.get 4
      i32.load offset=32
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const -1
        local.set 5
        local.get 1
        i32.const 8
        i32.sub
        local.tee 4
        i64.load
        local.set 7
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 7
        local.get 2
        call $fn_198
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
        i32.const 1
        local.get 2
        local.get 6
        i64.const -4294967296
        i64.and
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        select
        i32.eqz
        br_if 0 (;@2;)
        global.get 1
        i32.eqz
        local.get 3
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          call $fn_20
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.get 6
          i64.store
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          i32.const 110
          local.get 6
          i32.const 0
          call $fn_25
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          i64.const -4294967296
          i64.and
          i64.const 25769803776
          i64.eq
          br_if 1 (;@2;)
          local.get 1
          local.get 6
          i64.store
          i32.const 0
          local.set 5
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 6
    i64.store offset=12 align=4
    local.get 3
    local.get 5
    i32.store offset=20
    local.get 3
    local.get 7
    i64.store offset=24 align=4
    local.get 3
    local.get 4
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 747
  (func $fn_747 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i64 i64)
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
      i64.load offset=12 align=4
      local.set 4
      local.get 3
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
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_39
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_20
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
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
    local.get 1
    i64.store offset=4 align=4
    local.get 2
    local.get 4
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 748
  (func $fn_748 (type 6) (param i32 i32 i32)
    (local i32 i32 i64)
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
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 2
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
        local.set 3
      end
      global.get 1
      if (result i32)  ;; label = @2
        local.get 4
      else
        local.get 1
        i32.load8_u offset=36
        i32.const 4
        i32.and
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 1
        i32.const 56
        i32.sub
        global.get 1
        select
        local.set 1
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_253
          i32.const 0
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
        i32.load offset=16
        i64.load
        local.tee 5
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 5
          i32.wrap_i64
          local.tee 0
          i32.load
          i32.const 1
          i32.add
          local.set 1
          local.get 0
          local.get 1
          i32.store
        end
        local.get 2
        local.get 5
        i64.store offset=24
        local.get 2
        i32.const 1
        i32.store8 offset=5
        local.get 2
        local.get 2
        i32.const 24
        i32.add
        i32.store offset=16
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 749
  (func $fn_749 (type 0) (param i32 i32)
    (local i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=4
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
        local.get 2
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        i32.const 23450
        call $fn_529
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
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
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store)
  ;; Function 750
  (func $fn_750 (type 13) (param i32 i32) (result i64)
    (local i32 i32 i64 i64)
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
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i64.load offset=8 align=4
      local.set 4
      local.get 1
      i32.load offset=4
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
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.const 2
        i32.eq
        local.get 2
        local.get 1
        i32.const 0
        i32.ge_s
        global.get 1
        select
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 2
            i32.load offset=44
            local.get 1
            i32.le_u
            br_if 2 (;@2;)
            local.get 2
            i32.load offset=56
            local.get 1
            i32.const 2
            i32.shl
            i32.add
            i32.load
            local.tee 1
            i32.load
            i32.const 1
            i32.add
            local.set 2
            local.get 1
            local.get 2
            i32.store
          end
          global.get 1
          i32.eqz
          local.get 3
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 4
            call $fn_530
            i32.const 0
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
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          i32.const 22698
          i32.const 18527
          i32.const 3106
          i32.const 11990
          call $host_b
          unreachable
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 13968
        i32.const 18527
        i32.const 3107
        i32.const 11990
        call $host_b
        unreachable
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
  ;; Function 751
  (func $fn_751 (type 25) (param i32 i64 i64) (result i32)
    (local i32 i32 i32 i32 i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i64.load offset=12 align=4
      local.set 2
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
      local.get 3
      local.get 2
      i64.const -4294967296
      i64.lt_u
      global.get 1
      select
      local.set 3
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              block  ;; label = @6
                local.get 3
                br_if 0 (;@6;)
                local.get 2
                i32.wrap_i64
                local.tee 3
                i32.load16_u offset=6
                call $fn_256
                i32.eqz
                br_if 0 (;@6;)
                local.get 3
                i32.load offset=40
                local.tee 4
                i32.eqz
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=20
                local.tee 3
                i32.const 48
                i32.add
                local.set 6
                local.get 3
                i32.load offset=24
                i32.const -1
                i32.xor
                i32.const 2
                i32.shl
                i32.const -900
                i32.or
                local.get 3
                i32.add
                i32.load
                local.set 3
                loop  ;; label = @7
                  local.get 3
                  i32.eqz
                  br_if 4 (;@3;)
                  local.get 6
                  local.get 3
                  i32.const 1
                  i32.sub
                  local.tee 3
                  i32.const 3
                  i32.shl
                  i32.add
                  local.tee 7
                  i32.load offset=4
                  i32.const 224
                  i32.ne
                  if  ;; label = @8
                    local.get 7
                    i32.load
                    i32.const 67108863
                    i32.and
                    local.set 3
                    br 1 (;@7;)
                  end
                end
                local.get 1
                i64.const -4294967296
                i64.lt_u
                br_if 0 (;@6;)
                local.get 4
                i32.load offset=24
                local.get 3
                i32.const 3
                i32.shl
                i32.add
                i64.load
                local.tee 2
                i64.const -4294967296
                i64.and
                i64.const -34359738368
                i64.eq
                br_if 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              call $fn_38
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.get 2
            i32.wrap_i64
            call $fn_180
            local.set 3
            local.get 1
            i32.wrap_i64
            i32.load offset=20
            local.tee 0
            i32.const 40
            i32.add
            local.set 4
            local.get 0
            i32.load offset=24
            local.get 3
            i32.and
            i32.const -1
            i32.xor
            i32.const 2
            i32.shl
            local.get 0
            i32.add
            i32.load
            local.set 0
            loop  ;; label = @5
              local.get 0
              i32.eqz
              if  ;; label = @6
                i32.const 0
                return
              end
              local.get 4
              local.get 0
              i32.const 3
              i32.shl
              i32.add
              local.tee 0
              i32.load offset=4
              local.get 3
              i32.eq
              if  ;; label = @6
                local.get 0
                i32.const 0
                i32.ne
                return
              else
                local.get 0
                i32.load
                i32.const 67108863
                i32.and
                local.set 0
                br 1 (;@5;)
              end
              unreachable
            end
            unreachable
          end
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 17338
          i32.const 0
          call $fn_23
          i32.const 1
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
        i32.const -1
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 752
  ;; Direct callers in the API: QTS_SetProp
  (func $fn_752 (type 59) (param i32 i64 i32 i64)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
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
      i64.load offset=16 align=4
      local.set 3
      local.get 4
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
        local.get 2
        local.get 3
        local.get 1
        i32.const 16384
        call $fn_162
        drop
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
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
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store)
  ;; Function 753
  (func $fn_753 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 240
    i32.add
    local.set 2
    local.get 0
    i32.const 236
    i32.add
    local.set 0
    loop (result i32)  ;; label = @1
      local.get 0
      local.get 2
      i32.load
      local.tee 2
      i32.eq
      if  ;; label = @2
        i32.const 0
        return
      end
      local.get 1
      local.get 2
      i32.const 4
      i32.sub
      i32.load
      i32.eq
      if (result i32)  ;; label = @2
        local.get 2
        i32.const 20
        i32.sub
      else
        local.get 2
        i32.const 4
        i32.add
        local.set 2
        br 1 (;@1;)
      end
    end)
  ;; Function 754
  (func $fn_754 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i64)
    block  ;; label = @1
      local.get 0
      i32.load offset=16
      i32.load offset=148
      local.tee 1
      i32.eqz
      br_if 0 (;@1;)
      loop  ;; label = @2
        local.get 1
        i64.load offset=8
        local.tee 4
        i64.const -4294967296
        i64.lt_u
        br_if 1 (;@1;)
        local.get 4
        i32.wrap_i64
        local.tee 2
        i32.load16_u offset=6
        call $fn_256
        i32.eqz
        br_if 1 (;@1;)
        local.get 2
        i32.load offset=32
        local.tee 2
        i32.load16_u offset=17 align=1
        local.tee 3
        i32.const 4096
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.const 1024
          i32.and
          i32.eqz
          br_if 2 (;@1;)
          local.get 0
          local.get 2
          i32.load offset=68
          call $fn_33
          return
        end
        local.get 1
        i32.load
        local.tee 1
        br_if 0 (;@2;)
      end
    end
    i32.const 0)
  ;; Function 755
  (func $fn_755 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 2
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
        block  ;; label = @3
          block  ;; label = @4
            local.get 1
            i32.load
            i32.const 1
            i32.eq
            if  ;; label = @5
              i32.const 1
              local.get 2
              local.get 2
              i32.const 0
              i32.gt_s
              select
              local.set 3
              loop  ;; label = @6
                local.get 2
                i32.const 2
                i32.lt_s
                br_if 3 (;@3;)
                local.get 2
                i32.const 2
                i32.shl
                local.get 1
                i32.add
                local.tee 5
                i32.load offset=4
                local.tee 6
                i32.const 1
                i32.sub
                i32.const -2
                i32.lt_u
                br_if 2 (;@4;)
                local.get 6
                i32.const 1
                i32.and
                local.get 5
                i32.load
                i32.const 31
                i32.shr_u
                i32.ne
                br_if 2 (;@4;)
                local.get 2
                i32.const 1
                i32.sub
                local.set 2
                br 0 (;@6;)
              end
              unreachable
            end
            i32.const 22020
            i32.const 18527
            i32.const 11315
            i32.const 21902
            call $host_b
            unreachable
          end
          local.get 2
          local.set 3
        end
        local.get 3
        local.get 1
        i32.load offset=4
        i32.ne
        local.set 2
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 7
      local.get 2
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 3
          i32.store offset=4
          local.get 3
          i32.const 2
          i32.shl
          i32.const 8
          i32.add
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          call $fn_181
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 0
        end
        local.get 1
        local.get 0
        local.get 1
        local.get 0
        select
        global.get 1
        select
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
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 756
  (func $fn_756 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i32.load offset=16
      local.set 5
      local.get 3
      i32.load offset=20
      local.set 7
      local.get 3
      i32.load offset=24
      local.set 8
      local.get 3
      i32.load offset=4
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.load offset=4
        local.set 5
        local.get 2
        i32.const 1
        i32.sub
        i32.const -2
        i32.ge_u
        local.set 4
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          if  ;; label = @4
            local.get 2
            i32.const 1
            i32.and
            local.get 5
            i32.const 2
            i32.shl
            local.tee 7
            local.get 1
            i32.const 4
            i32.add
            i32.add
            i32.load
            i32.const 31
            i32.shr_u
            i32.eq
            br_if 2 (;@2;)
          end
          local.get 5
          i32.const 1
          i32.add
          local.tee 8
          i32.const 2
          i32.shl
          i32.const 8
          i32.add
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 4
          call $fn_181
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
        global.get 1
        i32.const 2
        i32.eq
        local.get 7
        local.get 4
        i32.eqz
        global.get 1
        select
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 0
            i32.const 16
            i32.add
            local.set 2
            local.get 0
            i32.load offset=4
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            local.get 1
            local.get 0
            call_indirect (type 0)
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.get 8
          i32.store offset=4
          local.get 4
          local.get 5
          i32.const 2
          i32.shl
          i32.add
          local.get 2
          i32.store offset=8
          local.get 4
          return
        end
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_252
        i32.const 2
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
        local.get 0
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 5
    i32.store offset=16
    local.get 3
    local.get 7
    i32.store offset=20
    local.get 3
    local.get 8
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
  ;; Function 757
  (func $fn_757 (type 20) (param i32 i64 i32) (result i32)
    local.get 1
    i64.const 0
    i64.ge_s
    if  ;; label = @1
      local.get 0
      local.get 1
      local.get 2
      call $fn_543
      return
    end
    local.get 0
    i32.const 45
    i32.store8
    local.get 0
    i32.const 1
    i32.add
    i64.const 0
    local.get 1
    i64.sub
    local.get 2
    call $fn_543
    i32.const 1
    i32.add)
  ;; Function 758
  (func $fn_758 (type 44) (param i32 i32 i32 i32 i32) (result i64)
    local.get 0
    local.get 1
    local.get 1
    local.get 2
    local.get 3
    local.get 4
    i32.const 0
    i32.const 55
    call $fn_541
    call $fn_818)
  ;; Function 759
  (func $fn_759 (type 17) (param i32 i64 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const -64
      i32.add
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=12
      local.set 2
      local.get 3
      i32.load offset=16
      local.set 4
      local.get 3
      i32.load offset=20
      local.set 5
      local.get 3
      i32.load offset=24
      local.set 6
      local.get 3
      i32.load offset=28
      local.set 7
      local.get 3
      i32.load offset=32
      local.set 8
      local.get 3
      i32.load offset=36
      local.set 9
      local.get 3
      i32.load offset=40
      local.set 10
      local.get 3
      i32.load offset=44
      local.set 12
      local.get 3
      i32.load offset=48
      local.set 13
      local.get 3
      i32.load offset=52
      local.set 15
      local.get 3
      i32.load offset=56
      local.set 14
      local.get 3
      i32.load offset=60
      local.set 16
      local.get 3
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
        local.set 11
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 80
        i32.sub
        local.tee 15
        global.set 0
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 19
        i64.const 4294967287
        i64.ne
        local.set 5
      end
      block  ;; label = @2
        local.get 5
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 5
          local.get 19
          i32.wrap_i64
          i32.const 7
          i32.eq
          global.get 1
          select
          local.tee 5
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 15
              local.get 1
              i64.extend32_s
              local.tee 1
              local.get 2
              call $fn_757
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 11
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 15
              local.get 2
              call $fn_118
              i32.const 0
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
          if  ;; label = @4
            i32.const 19372
            i32.const 18527
            i32.const 12225
            i32.const 21881
            call $host_b
            unreachable
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 5
          i32.load offset=4
          local.tee 4
          i32.const 1
          i32.ne
          local.set 8
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            br_if 1 (;@3;)
            local.get 5
            i32.load offset=8
            local.tee 8
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          local.get 11
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 22418
            i32.const 1
            call $fn_118
            i32.const 1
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
        if  ;; label = @3
          local.get 2
          i32.popcnt
          local.set 7
          local.get 5
          i32.const 4
          i32.add
          local.tee 6
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 16
          i32.const 0
          i32.lt_s
          local.set 8
        end
        block  ;; label = @3
          block  ;; label = @4
            local.get 8
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 11
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 5
                call $fn_540
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 10
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 10
                local.tee 5
                br_if 2 (;@4;)
                br 3 (;@3;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 7
              i32.const 2
              i32.lt_u
              local.tee 8
              br_if 1 (;@4;)
            end
            global.get 1
            i32.eqz
            local.get 11
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              call $fn_90
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 10
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 10
              i32.eqz
              br_if 2 (;@3;)
              local.get 5
              i32.load offset=4
              i32.const 2
              i32.shl
              local.tee 4
              if  ;; label = @6
                local.get 10
                i32.const 8
                i32.add
                local.tee 8
                local.get 5
                i32.const 8
                i32.add
                local.get 4
                memory.copy
              end
              local.get 10
              local.set 5
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 16
            i32.const 31
            i32.shr_u
            local.tee 8
            local.get 5
            i32.load offset=4
            local.tee 4
            i32.const 5
            i32.shl
            i32.const 30
            i32.or
            local.get 2
            i32.clz
            local.tee 6
            local.get 5
            i32.const 8
            i32.add
            local.tee 12
            local.get 4
            i32.const 2
            i32.shl
            i32.add
            i32.const 4
            i32.sub
            i32.load
            i32.clz
            i32.add
            i32.sub
            i32.const 31
            local.get 6
            i32.sub
            local.tee 13
            i32.div_s
            local.tee 9
            i32.add
            i32.const 1
            i32.add
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 11
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 4
            call $fn_40
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 14
          end
          global.get 1
          i32.const 2
          i32.eq
          local.get 4
          local.get 14
          i32.eqz
          global.get 1
          select
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=16
              local.tee 0
              i32.const 16
              i32.add
              local.set 2
              local.get 0
              i32.load offset=4
              local.set 0
            end
            global.get 1
            i32.eqz
            local.get 11
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              local.get 10
              local.get 0
              call_indirect (type 0)
              i32.const 5
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 0
            local.set 4
            local.get 8
            local.get 9
            local.get 14
            i32.add
            i32.add
            local.tee 8
            i32.const 0
            i32.store8
            block  ;; label = @5
              local.get 7
              i32.const 1
              i32.le_u
              if  ;; label = @6
                local.get 2
                i32.const 1
                i32.sub
                local.set 17
                local.get 9
                i32.const 0
                local.get 9
                i32.const 0
                i32.gt_s
                select
                local.set 18
                local.get 6
                i32.const 1
                i32.add
                local.set 9
                local.get 8
                local.set 6
                loop  ;; label = @7
                  local.get 4
                  local.get 18
                  i32.eq
                  br_if 2 (;@5;)
                  local.get 12
                  local.get 4
                  local.get 13
                  i32.mul
                  local.tee 7
                  i32.const 5
                  i32.shr_u
                  local.tee 2
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  local.get 7
                  i32.shr_u
                  local.set 3
                  block  ;; label = @8
                    local.get 9
                    local.get 7
                    i32.const 31
                    i32.and
                    local.tee 7
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 1
                    i32.add
                    local.tee 2
                    local.get 5
                    i32.load offset=4
                    i32.ge_u
                    br_if 0 (;@8;)
                    local.get 3
                    local.get 12
                    local.get 2
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.load
                    i32.const 32
                    local.get 7
                    i32.sub
                    i32.shl
                    i32.or
                    local.set 3
                  end
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.tee 6
                  local.get 3
                  local.get 17
                  i32.and
                  i32.load8_u offset=29088
                  i32.store8
                  local.get 4
                  i32.const 1
                  i32.add
                  local.set 4
                  br 0 (;@7;)
                end
                unreachable
              end
              local.get 2
              i32.const 2
              i32.sub
              local.tee 4
              i32.const 2
              i32.shl
              i32.const 39456
              i32.add
              i32.load
              local.tee 13
              i64.extend_i32_u
              local.set 1
              local.get 5
              i32.load offset=4
              local.set 5
              local.get 2
              i32.const 10
              i32.ne
              local.set 17
              local.get 4
              i32.const 39408
              i32.add
              local.set 18
              local.get 8
              local.set 6
              loop  ;; label = @6
                local.get 5
                local.set 4
                block  ;; label = @7
                  loop  ;; label = @8
                    local.get 4
                    i32.const 2
                    i32.ge_s
                    if  ;; label = @9
                      local.get 12
                      local.get 4
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const 4
                      i32.sub
                      i32.load
                      if  ;; label = @10
                        local.get 4
                        local.set 5
                        br 3 (;@7;)
                      else
                        local.get 4
                        i32.const 1
                        i32.sub
                        local.set 4
                        br 2 (;@8;)
                      end
                      unreachable
                    end
                  end
                  local.get 5
                  i32.const 0
                  i32.le_s
                  br_if 0 (;@7;)
                  i32.const 1
                  local.set 5
                  local.get 13
                  local.get 12
                  i32.load
                  local.tee 4
                  i32.le_u
                  br_if 0 (;@7;)
                  local.get 4
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 4
                  i64.extend_i32_u
                  local.set 1
                  local.get 2
                  i32.const 10
                  i32.eq
                  if  ;; label = @8
                    loop  ;; label = @9
                      local.get 6
                      i32.const 1
                      i32.sub
                      local.tee 6
                      local.get 1
                      i64.const 10
                      i64.div_u
                      local.tee 19
                      i64.const 246
                      i64.mul
                      local.get 1
                      i64.add
                      i32.wrap_i64
                      i32.const 48
                      i32.or
                      i32.store8
                      local.get 1
                      i64.const 10
                      i64.lt_u
                      local.get 19
                      local.set 1
                      i32.eqz
                      br_if 0 (;@9;)
                    end
                    br 3 (;@5;)
                  end
                  local.get 2
                  i64.extend_i32_u
                  local.set 20
                  loop  ;; label = @8
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.tee 6
                    local.get 1
                    local.get 20
                    local.get 1
                    local.get 20
                    i64.div_u
                    local.tee 19
                    i64.mul
                    i64.sub
                    i32.wrap_i64
                    i32.load8_u offset=29088
                    i32.store8
                    local.get 1
                    local.get 20
                    i64.lt_u
                    local.get 19
                    local.set 1
                    i32.eqz
                    br_if 0 (;@8;)
                  end
                  br 2 (;@5;)
                end
                i32.const 0
                local.set 4
                local.get 5
                local.set 7
                loop  ;; label = @7
                  local.get 7
                  i32.const 1
                  i32.sub
                  local.tee 7
                  i32.const 0
                  i32.ge_s
                  if  ;; label = @8
                    local.get 12
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    local.tee 3
                    i32.load
                    local.tee 9
                    i64.extend_i32_u
                    local.get 4
                    i64.extend_i32_u
                    i64.const 32
                    i64.shl
                    i64.or
                    local.get 1
                    i64.div_u
                    i32.wrap_i64
                    local.set 4
                    local.get 3
                    local.get 4
                    i32.store
                    local.get 9
                    local.get 4
                    local.get 13
                    i32.mul
                    i32.sub
                    local.set 4
                    br 1 (;@7;)
                  end
                end
                local.get 18
                i32.load8_u
                local.set 9
                i32.const 0
                local.set 7
                local.get 17
                i32.eqz
                if  ;; label = @7
                  loop  ;; label = @8
                    local.get 7
                    local.get 9
                    i32.eq
                    br_if 2 (;@6;)
                    local.get 6
                    i32.const 1
                    i32.sub
                    local.tee 6
                    local.get 4
                    local.get 4
                    i32.const 10
                    i32.div_u
                    local.tee 4
                    i32.const 246
                    i32.mul
                    i32.add
                    i32.const 48
                    i32.or
                    i32.store8
                    local.get 7
                    i32.const 1
                    i32.add
                    local.set 7
                    br 0 (;@8;)
                  end
                  unreachable
                end
                loop  ;; label = @7
                  local.get 7
                  local.get 9
                  i32.eq
                  br_if 1 (;@6;)
                  local.get 6
                  i32.const 1
                  i32.sub
                  local.tee 6
                  local.get 4
                  local.get 4
                  local.get 2
                  i32.div_u
                  local.tee 4
                  local.get 2
                  i32.mul
                  i32.sub
                  i32.load8_u offset=29088
                  i32.store8
                  local.get 7
                  i32.const 1
                  i32.add
                  local.set 7
                  br 0 (;@7;)
                end
                unreachable
              end
              unreachable
            end
            local.get 16
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 6
              i32.const 1
              i32.sub
              local.tee 6
              i32.const 45
              i32.store8
            end
            local.get 0
            i32.load offset=16
            local.tee 2
            i32.const 16
            i32.add
            local.set 5
            local.get 2
            i32.load offset=4
            local.set 2
          end
          global.get 1
          i32.eqz
          local.get 11
          i32.const 6
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 5
            local.get 10
            local.get 2
            call_indirect (type 0)
            i32.const 6
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          local.get 2
          local.get 8
          local.get 6
          i32.sub
          global.get 1
          select
          local.set 2
          global.get 1
          i32.eqz
          local.get 11
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 6
            local.get 2
            call $fn_118
            i32.const 7
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 1
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 0
            i32.const 16
            i32.add
            local.set 2
            local.get 0
            i32.load offset=4
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 11
          i32.const 8
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            local.get 14
            local.get 0
            call_indirect (type 0)
            i32.const 8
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
        local.get 1
        i64.const 25769803776
        global.get 1
        select
        local.set 1
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 15
        i32.const 80
        i32.add
        global.set 0
        local.get 1
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i64.store offset=4 align=4
    local.get 3
    local.get 2
    i32.store offset=12
    local.get 3
    local.get 4
    i32.store offset=16
    local.get 3
    local.get 5
    i32.store offset=20
    local.get 3
    local.get 6
    i32.store offset=24
    local.get 3
    local.get 7
    i32.store offset=28
    local.get 3
    local.get 8
    i32.store offset=32
    local.get 3
    local.get 9
    i32.store offset=36
    local.get 3
    local.get 10
    i32.store offset=40
    local.get 3
    local.get 12
    i32.store offset=44
    local.get 3
    local.get 13
    i32.store offset=48
    local.get 3
    local.get 15
    i32.store offset=52
    local.get 3
    local.get 14
    i32.store offset=56
    local.get 3
    local.get 16
    i32.store offset=60
    global.get 2
    global.get 2
    i32.load
    i32.const -64
    i32.sub
    i32.store
    i64.const 0)
  ;; Function 760
  (func $fn_760 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=4
      local.set 1
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 5
      local.get 4
      i32.load offset=16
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 16
        i32.add
        local.set 5
        local.get 1
        local.get 2
        i32.shl
        local.get 2
        i32.sub
        i32.const 17
        i32.add
        local.set 4
        local.get 0
        i32.load
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 5
        local.get 4
        local.get 0
        call_indirect (type 3)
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
        local.get 0
        if  ;; label = @3
          local.get 0
          i64.const 0
          i64.store offset=8 align=4
          local.get 0
          i32.const 1
          i32.store
          local.get 0
          local.get 1
          i32.const 2147483647
          i32.and
          local.get 2
          i32.const 31
          i32.shl
          i32.or
          i32.store offset=4
        end
        local.get 0
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 5
    i32.store offset=12
    local.get 3
    local.get 4
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
  ;; Function 761
  (func $fn_761 (type 22) (param i32 i32 i32) (result i64)
    (local i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
      local.set 4
      local.get 3
      i64.load offset=16 align=4
      local.set 6
      local.get 3
      i32.load offset=4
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
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          if (result i32)  ;; label = @4
            local.get 4
          else
            global.get 0
            i32.const -64
            i32.add
            local.tee 4
            global.set 0
            local.get 1
            i32.const 0
            i32.lt_s
          end
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              local.get 1
              i32.const 2147483647
              i32.and
              call $fn_224
              local.set 1
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              local.get 1
              call $fn_118
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 6
            end
            global.get 1
            i32.eqz
            br_if 1 (;@3;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=16
            local.tee 0
            i32.load offset=44
            local.get 1
            i32.le_u
            br_if 2 (;@2;)
            block  ;; label = @5
              block  ;; label = @6
                local.get 0
                i32.load offset=56
                local.tee 0
                local.get 1
                i32.const 2
                i32.shl
                i32.add
                i32.load
                local.tee 1
                i32.load offset=8
                i32.const -1073741824
                i32.and
                i32.const 1073741824
                i32.eq
                br_if 0 (;@6;)
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
                local.get 1
                i32.load offset=4
                i32.const -2147483648
                i32.ne
                br_if 0 (;@6;)
                local.get 0
                i32.load offset=188
                local.set 1
              end
              local.get 1
              local.get 1
              i32.load
              i32.const 1
              i32.add
              i32.store
              local.get 1
              i64.extend_i32_u
              i64.const -30064771072
              i64.or
              local.set 6
              br 2 (;@3;)
            end
            local.get 1
            local.get 1
            i32.load
            i32.const 1
            i32.add
            i32.store
            local.get 1
            i64.extend_i32_u
            i64.const -34359738368
            i64.or
            local.set 6
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const -64
          i32.sub
          global.set 0
          local.get 6
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 13990
        i32.const 18527
        i32.const 3177
        i32.const 14299
        call $host_b
        unreachable
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 6
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 762
  (func $fn_762 (type 0) (param i32 i32)
    (local i32 i32 i32 i32 i32 i64)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=8
      local.set 3
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 2
      i64.load offset=16 align=4
      local.set 7
      local.get 2
      i32.load offset=24
      local.set 5
      local.get 2
      i32.load offset=4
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 236
        i32.add
        local.set 5
        local.get 0
        i32.load offset=240
        local.set 3
      end
      loop  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          local.get 3
          local.tee 4
          i32.ne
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
          if  ;; label = @4
            local.get 4
            i32.load offset=4
            local.set 3
            local.get 1
            if  ;; label = @5
              local.get 4
              i32.load8_u offset=81
              br_if 3 (;@2;)
            end
            local.get 4
            i32.load
            local.tee 2
            local.get 3
            i32.store offset=4
            local.get 3
            local.get 2
            i32.store
            local.get 4
            i64.const 0
            i64.store align=4
            local.get 4
            i32.const 20
            i32.sub
            local.tee 4
            i64.extend_i32_u
            i64.const -12884901888
            i64.or
            local.set 7
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            call $fn_20
            i32.const 0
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
      end
      return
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
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    local.get 4
    i32.store offset=12
    local.get 2
    local.get 7
    i64.store offset=16 align=4
    local.get 2
    local.get 5
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store)
  ;; Function 763
  (func $fn_763 (type 0) (param i32 i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 8
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=4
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
        local.set 3
      end
      global.get 1
      if (result i32)  ;; label = @2
        local.get 2
      else
        local.get 0
        i32.load offset=56
        local.get 1
        i32.const 2
        i32.shl
        i32.add
        i32.load
        local.tee 1
        i32.load
        local.set 2
        local.get 1
        local.get 2
        i32.const 1
        i32.sub
        i32.store
        local.get 2
        i32.const 1
        i32.le_s
      end
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      i32.const 0
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      select
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_433
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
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
    i32.store offset=4
    global.get 2
    global.get 2
    i32.load
    i32.const 8
    i32.add
    i32.store)
  ;; Function 764
  (func $fn_764 (type 9) (param i32)
    (local i32)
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
        local.set 0
      end
      local.get 0
      local.get 0
      i32.const -4
      i32.and
      global.get 1
      select
      local.set 0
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
        local.get 1
      end
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        call $fn_192
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.get 0
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store)
  ;; Function 765
  (func $fn_765 (type 0) (param i32 i32)
    (local i32 i32 i32 i64)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i64.load offset=8 align=4
      local.set 5
      local.get 2
      i32.load offset=16
      local.set 2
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
        local.get 1
        i32.load offset=96
        local.set 3
      end
      local.get 3
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.load offset=72
          local.set 2
        end
        loop  ;; label = @3
          global.get 1
          i32.const 2
          i32.eq
          local.get 3
          local.get 2
          local.get 3
          i32.lt_u
          global.get 1
          select
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i64.load
              local.set 5
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 5
              call $fn_35
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              i32.const 8
              i32.add
              local.set 2
              local.get 1
              i32.load offset=96
              local.set 3
              br 2 (;@3;)
            end
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.load offset=64
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_35
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.load offset=16
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          call $fn_35
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 19924
        i32.const 18527
        i32.const 20355
        i32.const 14932
        call $host_b
        unreachable
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 5
    i64.store offset=8 align=4
    local.get 3
    local.get 2
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 766
  (func $fn_766 (type 19) (param i32 i32 i32 i32)
    (local i32 i32 i32 i32 i32)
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
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=4
      local.set 1
      local.get 5
      i32.load offset=8
      local.set 2
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 5
      i32.load offset=16
      local.set 4
      local.get 5
      i32.load offset=20
      local.set 7
      local.get 5
      i32.load offset=24
      local.set 8
      local.get 5
      i32.load offset=28
      local.set 5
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
      loop  ;; label = @2
        local.get 4
        local.get 2
        local.get 7
        i32.gt_s
        global.get 1
        select
        local.tee 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            local.get 7
            i32.add
            local.tee 5
            i32.load8_u
            local.tee 4
            i32.const 19
            i32.add
            local.set 8
            local.get 4
            local.get 8
            local.get 4
            i32.const 178
            i32.lt_u
            select
            local.get 4
            local.get 3
            select
            i32.const 2
            i32.shl
            local.tee 4
            i32.load8_u offset=27968
            local.set 8
            local.get 4
            i32.load8_u offset=27971
            i32.const 28
            i32.sub
            i32.const 255
            i32.and
            i32.const 251
            i32.lt_u
            local.get 7
            i32.const 5
            i32.add
            local.get 2
            i32.gt_s
            i32.or
            i32.eqz
            local.set 4
          end
          local.get 4
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              i32.load offset=1 align=1
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 4
              call $fn_124
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 7
            local.get 8
            i32.add
            local.set 7
            br 2 (;@2;)
          end
        end
      end
      return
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
    i32.store offset=4
    local.get 6
    local.get 2
    i32.store offset=8
    local.get 6
    local.get 3
    i32.store offset=12
    local.get 6
    local.get 4
    i32.store offset=16
    local.get 6
    local.get 7
    i32.store offset=20
    local.get 6
    local.get 8
    i32.store offset=24
    local.get 6
    local.get 5
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store)
  ;; Function 767
  (func $fn_767 (type 0) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 40
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i32.load offset=4
      local.set 1
      local.get 7
      i32.load offset=8
      local.set 2
      local.get 7
      i32.load offset=12
      local.set 3
      local.get 7
      i32.load offset=16
      local.set 5
      local.get 7
      i64.load offset=20 align=4
      local.set 9
      local.get 7
      i32.load offset=28
      local.set 6
      local.get 7
      i32.load offset=32
      local.set 8
      local.get 7
      i32.load offset=36
      local.set 7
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
        local.get 1
        i32.load8_u offset=4
        i32.const 15
        i32.and
        local.set 3
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    block  ;; label = @9
                      local.get 3
                      br_table 0 (;@9;) 2 (;@7;) 3 (;@6;) 3 (;@6;) 5 (;@4;) 3 (;@6;) 4 (;@5;) 3 (;@6;)
                    end
                    local.get 1
                    local.get 1
                    i32.load16_u offset=4
                    i32.const 512
                    i32.or
                    i32.store16 offset=4
                    local.get 1
                    i32.load offset=20
                    local.tee 5
                    i32.const 48
                    i32.add
                    local.set 3
                  end
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      local.get 5
                      i32.load offset=32
                      i32.lt_s
                      local.set 8
                      local.get 1
                      i32.load offset=24
                      local.set 6
                    end
                    local.get 8
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.load
                        i32.const 26
                        i32.shr_u
                        local.set 8
                        local.get 2
                        i32.const 3
                        i32.shl
                        local.get 6
                        i32.add
                        local.set 6
                      end
                      global.get 1
                      i32.eqz
                      local.get 4
                      i32.eqz
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 6
                        local.get 8
                        call $fn_432
                        i32.const 0
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        i32.const 1
                        i32.add
                        local.set 2
                        local.get 3
                        i32.const 8
                        i32.add
                        local.set 3
                        br 2 (;@8;)
                      end
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 0
                    i32.load offset=4
                    local.set 3
                    local.get 0
                    i32.const 16
                    i32.add
                    local.set 2
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 1
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    local.get 6
                    local.get 3
                    call_indirect (type 0)
                    i32.const 1
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 5
                    call $fn_285
                    i32.const 2
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i64.const 0
                    i64.store offset=20 align=4
                    local.get 1
                    i32.load16_u offset=6
                    i32.const 24
                    i32.mul
                    local.tee 5
                    local.get 0
                    i32.load offset=68
                    i32.add
                    i32.load offset=8
                    local.set 3
                  end
                  local.get 3
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 9
                    local.get 1
                    i64.extend_i32_u
                    i64.const -4294967296
                    i64.or
                    global.get 1
                    select
                    local.set 9
                    global.get 1
                    i32.eqz
                    local.get 4
                    i32.const 3
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 9
                      local.get 3
                      call_indirect (type 10)
                      i32.const 3
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.const 0
                    i32.store offset=40
                    local.get 1
                    i64.const 0
                    i64.store offset=32
                    local.get 1
                    i32.const 0
                    i32.store16 offset=6
                    local.get 1
                    i32.load offset=8
                    local.tee 3
                    local.get 1
                    i32.load offset=12
                    local.tee 5
                    i32.store offset=4
                    local.get 5
                    local.get 3
                    i32.store
                    local.get 1
                    i64.const 0
                    i64.store offset=8
                    local.get 0
                    i32.load8_u offset=104
                    i32.const 2
                    i32.eq
                    if  ;; label = @9
                      local.get 1
                      i32.load
                      br_if 7 (;@2;)
                      local.get 1
                      i32.load offset=16
                      br_if 7 (;@2;)
                      br 6 (;@3;)
                    end
                    local.get 1
                    i32.load offset=16
                    i32.eqz
                    br_if 5 (;@3;)
                    local.get 1
                    local.get 1
                    i32.load8_u offset=4
                    i32.const 239
                    i32.and
                    i32.store8 offset=4
                    return
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=20
                  local.set 2
                end
                local.get 2
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=24
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 2
                    local.get 3
                    i32.const 1
                    call $fn_766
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
                if  ;; label = @7
                  local.get 1
                  i32.load offset=32
                  i32.eqz
                  local.set 2
                end
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    br_if 1 (;@7;)
                    i32.const 0
                    local.set 2
                  end
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.load16_u offset=40
                      local.tee 5
                      local.get 1
                      i32.load16_u offset=42
                      i32.add
                      local.get 2
                      i32.le_u
                      local.tee 3
                      br_if 2 (;@7;)
                      local.get 2
                      i32.const 12
                      i32.mul
                      local.tee 5
                      local.get 1
                      i32.load offset=32
                      i32.add
                      i32.load
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 4
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 3
                      call $fn_124
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      br 1 (;@8;)
                    end
                  end
                end
                local.get 2
                i32.const 0
                global.get 1
                select
                local.set 2
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 1
                    i32.load offset=60
                    local.get 2
                    i32.le_s
                    local.set 3
                  end
                  local.get 7
                  local.get 3
                  global.get 1
                  select
                  local.tee 7
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    i32.const 0
                    global.get 1
                    select
                    local.set 2
                    loop  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 2
                        local.get 1
                        i32.load offset=64
                        i32.lt_s
                        local.set 3
                      end
                      local.get 3
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.const 3
                          i32.shl
                          local.tee 5
                          local.get 1
                          i32.load offset=36
                          i32.add
                          i32.load offset=4
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        local.get 4
                        i32.const 6
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 3
                          call $fn_124
                          i32.const 6
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.const 1
                          i32.add
                          local.set 2
                          br 2 (;@9;)
                        end
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=52
                      local.set 2
                    end
                    local.get 2
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 4
                      i32.const 7
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 2
                        call $fn_192
                        i32.const 7
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=28
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    local.get 4
                    i32.const 8
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 2
                      call $fn_124
                      i32.const 8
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
                      i32.load8_u offset=18
                      i32.const 4
                      i32.and
                      local.set 2
                    end
                    local.get 2
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 1
                        i32.load offset=68
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      local.get 4
                      i32.const 9
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        local.get 2
                        call $fn_124
                        i32.const 9
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=4
                        local.set 5
                        local.get 1
                        i32.load offset=80
                        local.set 3
                        local.get 0
                        i32.const 16
                        i32.add
                        local.set 2
                      end
                      global.get 1
                      i32.eqz
                      local.get 4
                      i32.const 10
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 2
                        local.get 3
                        local.get 5
                        call_indirect (type 0)
                        i32.const 10
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=4
                        local.set 5
                        local.get 1
                        i32.load offset=84
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      local.get 4
                      i32.const 11
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 2
                        local.get 3
                        local.get 5
                        call_indirect (type 0)
                        i32.const 11
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      i32.load offset=8
                      local.tee 2
                      local.get 1
                      i32.load offset=12
                      local.tee 3
                      i32.store offset=4
                      local.get 3
                      local.get 2
                      i32.store
                      local.get 1
                      i64.const 0
                      i64.store offset=8 align=4
                      block  ;; label = @10
                        local.get 0
                        i32.load8_u offset=104
                        i32.const 2
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 1
                        i32.load
                        i32.eqz
                        br_if 0 (;@10;)
                        br 8 (;@2;)
                      end
                      local.get 0
                      i32.const 16
                      i32.add
                      local.set 2
                      local.get 0
                      i32.load offset=4
                      local.set 0
                    end
                    global.get 1
                    i32.eqz
                    local.get 4
                    i32.const 12
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 2
                      local.get 1
                      local.get 0
                      call_indirect (type 0)
                      i32.const 12
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      return
                    end
                  end
                  local.get 7
                  i32.eqz
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.const 3
                      i32.shl
                      local.tee 5
                      local.get 1
                      i32.load offset=56
                      i32.add
                      local.tee 3
                      i64.load
                      local.set 9
                    end
                    global.get 1
                    i32.eqz
                    local.get 4
                    i32.const 13
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 9
                      call $fn_35
                      i32.const 13
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 2
                      i32.const 1
                      i32.add
                      local.set 2
                      br 2 (;@7;)
                    end
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                call $fn_47
                unreachable
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.load offset=16
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 14
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              call $fn_124
              i32.const 14
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.load offset=28
                local.set 5
                local.get 2
                local.get 1
                i32.load offset=32
                i32.lt_s
                local.set 3
              end
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  local.get 2
                  i32.const 4
                  i32.shl
                  i32.add
                  local.tee 3
                  i32.load
                  local.set 5
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 15
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  call $fn_124
                  i32.const 15
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  i64.load offset=8
                  local.set 9
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 16
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 9
                  call $fn_35
                  i32.const 16
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 16
              i32.add
              local.set 3
              local.get 0
              i32.load offset=4
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 17
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 5
              local.get 2
              call_indirect (type 0)
              i32.const 17
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            local.get 2
            i32.const 0
            global.get 1
            select
            local.set 2
            loop  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i32.load offset=40
                  local.set 5
                  local.get 1
                  i32.load offset=44
                  local.get 2
                  i32.le_s
                  local.tee 6
                  br_if 1 (;@6;)
                  local.get 2
                  i32.const 20
                  i32.mul
                  local.get 5
                  i32.add
                  local.tee 5
                  i32.load offset=8
                  i32.eqz
                  local.set 6
                end
                local.get 6
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.load offset=4
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 4
                  i32.const 18
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 6
                    call $fn_142
                    i32.const 18
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.load offset=16
                  local.set 6
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 19
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  call $fn_124
                  i32.const 19
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.load offset=12
                  local.set 5
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 20
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  call $fn_124
                  i32.const 20
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=4
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 21
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 5
              local.get 2
              call_indirect (type 0)
              i32.const 21
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=4
              local.set 5
              local.get 1
              i32.load offset=52
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 22
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 2
              local.get 5
              call_indirect (type 0)
              i32.const 22
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            local.get 2
            i32.const 0
            global.get 1
            select
            local.set 2
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 1
                i32.load offset=68
                i32.lt_s
                local.set 6
                local.get 1
                i32.load offset=64
                local.set 5
              end
              local.get 6
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 4
                  i32.shl
                  local.tee 6
                  local.get 5
                  i32.add
                  i32.load offset=8
                  local.set 5
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 23
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 5
                  call $fn_124
                  i32.const 23
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=4
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 24
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 5
              local.get 2
              call_indirect (type 0)
              i32.const 24
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.load offset=4
              local.set 5
              local.get 1
              i32.load offset=116
              local.set 2
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 25
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 2
              local.get 5
              call_indirect (type 0)
              i32.const 25
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.load offset=80
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 26
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_35
              i32.const 26
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.load offset=88
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 27
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_35
              i32.const 27
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.load offset=184
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 28
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_35
              i32.const 28
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.load offset=192
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 29
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_35
              i32.const 29
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.load offset=152
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 30
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_35
              i32.const 30
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.load offset=160
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 31
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_35
              i32.const 31
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.load offset=168
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 32
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_35
              i32.const 32
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.load offset=200
              local.set 9
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 33
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 9
              call $fn_35
              i32.const 33
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.load offset=24
              local.tee 2
              if  ;; label = @6
                local.get 1
                i32.load offset=20
                local.tee 5
                local.get 2
                i32.store offset=4
                local.get 2
                local.get 5
                i32.store
                local.get 1
                i64.const 0
                i64.store offset=20 align=4
              end
              local.get 1
              i32.load offset=8
              local.tee 2
              local.get 1
              i32.load offset=12
              local.tee 5
              i32.store offset=4
              local.get 5
              local.get 2
              i32.store
              local.get 1
              i64.const 0
              i64.store offset=8 align=4
              block  ;; label = @6
                local.get 0
                i32.load8_u offset=104
                i32.const 2
                i32.ne
                local.tee 2
                br_if 0 (;@6;)
                local.get 1
                i32.load
                i32.eqz
                local.tee 2
                br_if 0 (;@6;)
                br 4 (;@2;)
              end
              local.get 0
              i32.load offset=4
              local.set 0
            end
            global.get 1
            i32.eqz
            local.get 4
            i32.const 34
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 3
              local.get 1
              local.get 0
              call_indirect (type 0)
              i32.const 34
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              return
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=32
            i32.eqz
            local.set 2
          end
          local.get 2
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            local.get 4
            i32.const 35
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_765
              i32.const 35
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i64.load offset=40
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 36
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            call $fn_35
            i32.const 36
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i64.load offset=48
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 37
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            call $fn_35
            i32.const 37
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            i32.load offset=8
            local.tee 2
            local.get 1
            i32.load offset=12
            local.tee 3
            i32.store offset=4
            local.get 3
            local.get 2
            i32.store
            local.get 1
            i64.const 0
            i64.store offset=8
            block  ;; label = @5
              local.get 0
              i32.load8_u offset=104
              i32.const 2
              i32.ne
              br_if 0 (;@5;)
              local.get 1
              i32.load
              i32.eqz
              br_if 0 (;@5;)
              br 3 (;@2;)
            end
            local.get 0
            i32.const 16
            i32.add
            local.set 2
            local.get 0
            i32.load offset=4
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 4
          i32.const 38
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            local.get 1
            local.get 0
            call_indirect (type 0)
            i32.const 38
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 39
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 0
          call_indirect (type 0)
          i32.const 39
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=88
        local.tee 2
        local.get 1
        i32.const 8
        i32.add
        local.tee 3
        i32.store offset=4
        local.get 1
        local.get 0
        i32.const 88
        i32.add
        i32.store offset=12
        local.get 1
        local.get 2
        i32.store offset=8
        local.get 0
        local.get 3
        i32.store offset=88
      end
      return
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    local.get 4
    local.get 9
    i64.store offset=20 align=4
    local.get 4
    local.get 6
    i32.store offset=28
    local.get 4
    local.get 8
    i32.store offset=32
    local.get 4
    local.get 7
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store)
  ;; Function 768
  (func $fn_768 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block (result i32)  ;; label = @1
      i32.const 0
      local.get 0
      i32.load8_u offset=18
      i32.const 4
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 0
      i32.load offset=80
      local.tee 6
      i32.eqz
      br_if 0 (;@1;)
      drop
      i32.const 0
      local.get 4
      i32.const 8
      i32.add
      local.tee 7
      local.get 6
      local.get 6
      local.get 0
      i32.load offset=76
      i32.add
      local.tee 8
      call $fn_347
      local.tee 0
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      drop
      local.get 4
      i32.load offset=8
      i32.const 0
      local.get 7
      local.get 0
      local.get 6
      i32.add
      local.tee 0
      local.get 8
      call $fn_347
      local.tee 9
      i32.const 0
      i32.lt_s
      br_if 0 (;@1;)
      drop
      i32.const 1
      i32.add
      local.set 6
      local.get 4
      i32.load offset=8
      i32.const 1
      i32.add
      local.set 7
      block  ;; label = @2
        local.get 1
        i32.const -1
        i32.eq
        br_if 0 (;@2;)
        local.get 0
        local.get 9
        i32.add
        local.set 3
        i32.const 0
        local.set 9
        loop  ;; label = @3
          local.get 3
          local.get 8
          i32.ge_u
          br_if 1 (;@2;)
          local.get 3
          i32.const 1
          i32.add
          local.set 0
          block (result i32)  ;; label = @4
            local.get 3
            i32.load8_u
            local.tee 5
            i32.eqz
            if  ;; label = @5
              i32.const 0
              local.set 3
              i32.const 0
              local.get 4
              i32.const 8
              i32.add
              local.get 0
              local.get 8
              call $fn_347
              local.tee 5
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              drop
              local.get 4
              i32.load offset=8
              local.set 11
              i32.const 0
              local.get 4
              i32.const 12
              i32.add
              local.get 0
              local.get 5
              i32.add
              local.tee 0
              local.get 8
              call $fn_548
              local.tee 10
              i32.const 0
              i32.lt_s
              br_if 4 (;@1;)
              drop
              local.get 0
              local.get 10
              i32.add
              local.set 0
              local.get 4
              i32.load offset=12
              local.get 6
              i32.add
              br 1 (;@4;)
            end
            local.get 6
            local.get 5
            i32.const 1
            i32.sub
            local.tee 5
            i32.const 255
            i32.and
            i32.const 5
            i32.div_u
            local.tee 11
            i32.const -5
            i32.mul
            local.get 5
            i32.add
            i32.const 255
            i32.and
            i32.add
            i32.const 1
            i32.sub
          end
          i32.const 0
          local.set 3
          i32.const 0
          local.get 4
          i32.const 12
          i32.add
          local.get 0
          local.get 8
          call $fn_548
          local.tee 10
          i32.const 0
          i32.lt_s
          br_if 2 (;@1;)
          drop
          local.get 1
          local.get 9
          local.get 11
          i32.add
          local.tee 9
          i32.lt_u
          br_if 1 (;@2;)
          local.get 0
          local.get 10
          i32.add
          local.set 3
          local.get 4
          i32.load offset=12
          local.get 7
          i32.add
          local.set 7
          local.set 6
          br 0 (;@3;)
        end
        unreachable
      end
      local.get 7
      local.set 3
      local.get 6
    end
    local.get 2
    local.get 3
    i32.store
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 769
  (func $fn_769 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32)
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
      i64.load offset=4 align=4
      local.set 1
      local.get 3
      i32.load offset=12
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
        local.set 6
      end
      local.get 2
      local.get 1
      i64.const -4294967296
      i64.lt_u
      global.get 1
      select
      local.set 2
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 5
          i32.load offset=20
          local.tee 4
          i32.const 48
          i32.add
          local.set 8
          local.get 4
          local.get 4
          i32.load offset=24
          i32.const -1
          i32.xor
          i32.const 2
          i32.shl
          i32.const -236
          i32.or
          i32.add
          i32.load
          local.set 2
          block  ;; label = @4
            loop  ;; label = @5
              local.get 2
              if  ;; label = @6
                local.get 8
                local.get 2
                i32.const 1
                i32.sub
                local.tee 7
                i32.const 3
                i32.shl
                i32.add
                local.tee 2
                i32.load offset=4
                i32.const 58
                i32.eq
                br_if 2 (;@4;)
                local.get 2
                i32.load
                i32.const 67108863
                i32.and
                local.set 2
                br 1 (;@5;)
              end
            end
            local.get 4
            i32.load offset=44
            local.tee 5
            i32.eqz
            br_if 2 (;@2;)
            local.get 5
            i32.load offset=20
            local.tee 2
            i32.const 48
            i32.add
            local.set 4
            local.get 2
            i32.load offset=24
            i32.const -1
            i32.xor
            i32.const 2
            i32.shl
            i32.const -236
            i32.or
            local.get 2
            i32.add
            i32.load
            local.set 2
            loop  ;; label = @5
              local.get 2
              i32.eqz
              br_if 3 (;@2;)
              local.get 4
              local.get 2
              i32.const 1
              i32.sub
              local.tee 7
              i32.const 3
              i32.shl
              i32.add
              local.tee 2
              i32.load offset=4
              i32.const 58
              i32.eq
              br_if 1 (;@4;)
              local.get 2
              i32.load
              i32.const 67108863
              i32.and
              local.set 2
              br 0 (;@5;)
            end
            unreachable
          end
          local.get 2
          i32.load
          i32.const 1073741823
          i32.gt_u
          br_if 1 (;@2;)
          local.get 5
          i32.load offset=24
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 1
          i64.const -4294967296
          i64.and
          i64.const -30064771072
          i64.ne
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_207
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 3
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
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
    local.get 2
    local.get 3
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 770
  (func $fn_770 (type 40) (param i32 i32 i32 i32 i32)
    (local i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 40
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 5
      i32.load
      local.set 0
      local.get 5
      i32.load offset=8
      local.set 2
      local.get 5
      i32.load offset=12
      local.set 3
      local.get 5
      i32.load offset=16
      local.set 4
      local.get 5
      i64.load offset=20 align=4
      local.set 8
      local.get 5
      i32.load offset=28
      local.set 7
      local.get 5
      i64.load offset=32 align=4
      local.set 9
      local.get 5
      i32.load offset=4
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 256
        i32.sub
        local.tee 7
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 7
        i32.const 256
        local.get 2
        local.get 3
        call $fn_350
        drop
        i32.const 0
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
        i32.const 3
        i32.shl
        local.get 0
        i32.add
        local.tee 1
        i64.load offset=104
        local.set 8
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        i32.const 3
        call $fn_106
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      block  ;; label = @2
        global.get 1
        i32.const 1
        local.get 1
        local.get 8
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        select
        i32.eqz
        if  ;; label = @3
          i64.const 8589934592
          local.set 8
          br 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 7
          call $fn_298
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 9
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          i32.const 54
          local.get 9
          i32.const 3
          call $fn_31
          drop
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        local.get 4
        i32.or
        i32.eqz
        br_if 0 (;@2;)
        global.get 1
        i32.eqz
        local.get 6
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          i32.const 0
          i32.const 0
          i32.const 0
          i32.const 0
          call $fn_349
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.const 5
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        call $fn_139
        i32.const 5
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
        i32.const 256
        i32.add
        global.set 0
      end
      return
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
    i32.store offset=4
    local.get 5
    local.get 2
    i32.store offset=8
    local.get 5
    local.get 3
    i32.store offset=12
    local.get 5
    local.get 4
    i32.store offset=16
    local.get 5
    local.get 8
    i64.store offset=20 align=4
    local.get 5
    local.get 7
    i32.store offset=28
    local.get 5
    local.get 9
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store)
  ;; Function 771
  ;; Direct call path from QTS_bjson_decode
  ;; Direct callers in the API: QTS_bjson_decode
  (func $via_QTS_bjson_decode_771 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32)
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
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=8
      local.set 3
      local.get 1
      i32.load offset=12
      local.set 4
      local.get 1
      i32.load offset=16
      local.set 5
      local.get 1
      i32.load offset=20
      local.set 7
      local.get 1
      i32.load offset=24
      local.set 8
      local.get 1
      i32.load offset=4
      local.set 2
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
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 8
        global.set 0
        local.get 8
        i32.const 12
        i32.add
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $via_QTS_bjson_decode_63
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          br_if 1 (;@2;)
          local.get 8
          i32.load offset=12
          local.tee 3
          i32.const 0
          i32.lt_s
          local.set 4
          local.get 0
          i32.load
          local.set 2
        end
        local.get 4
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            i32.const 13201
            i32.const 0
            call $fn_55
            i32.const 1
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
          local.get 3
          i32.const 1
          i32.and
          local.set 7
          local.get 3
          i32.const 1
          i32.shr_u
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 4
          local.get 7
          call $fn_225
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 2
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 5
        else
          local.get 2
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.const -1
            i32.store offset=28
            br 2 (;@2;)
          end
          local.get 4
          local.get 7
          i32.shl
          local.tee 3
          local.get 0
          i32.load offset=12
          local.get 0
          i32.load offset=8
          local.tee 4
          i32.sub
          i32.gt_u
        end
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 6
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            call $via_QTS_bjson_decode_206
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load
            i32.load offset=16
            local.set 0
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 2
            call $fn_400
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
          local.get 2
          i32.const 16
          i32.add
          local.set 5
          local.get 3
          if  ;; label = @4
            local.get 5
            local.get 4
            local.get 3
            memory.copy
          end
          local.get 0
          local.get 0
          i32.load offset=8
          local.get 3
          i32.add
          i32.store offset=8
          local.get 7
          i32.eqz
          if  ;; label = @4
            local.get 3
            local.get 5
            i32.add
            i32.const 0
            i32.store8
          end
          local.get 2
          local.set 5
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 16
        i32.add
        global.set 0
        local.get 5
        return
      end
      unreachable
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    local.get 3
    i32.store offset=8
    local.get 1
    local.get 4
    i32.store offset=12
    local.get 1
    local.get 5
    i32.store offset=16
    local.get 1
    local.get 7
    i32.store offset=20
    local.get 1
    local.get 8
    i32.store offset=24
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i32.const 0)
  ;; Function 772
  (func $fn_772 (type 0) (param i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    local.get 1
    i32.add
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        local.get 0
        i32.load offset=4
        local.tee 2
        i32.const 1
        i32.and
        br_if 0 (;@2;)
        local.get 2
        i32.const 2
        i32.and
        i32.eqz
        br_if 1 (;@1;)
        local.get 0
        i32.load
        local.tee 2
        local.get 1
        i32.add
        local.set 1
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 0
              local.get 2
              i32.sub
              local.tee 0
              i32.const 88456
              i32.load
              i32.ne
              if  ;; label = @6
                local.get 0
                i32.load offset=12
                local.set 3
                local.get 2
                i32.const 255
                i32.le_u
                if  ;; label = @7
                  local.get 3
                  local.get 0
                  i32.load offset=8
                  local.tee 4
                  i32.ne
                  br_if 2 (;@5;)
                  i32.const 88436
                  i32.const 88436
                  i32.load
                  i32.const -2
                  local.get 2
                  i32.const 3
                  i32.shr_u
                  i32.rotl
                  i32.and
                  i32.store
                  br 5 (;@2;)
                end
                local.get 0
                i32.load offset=24
                local.set 6
                local.get 0
                local.get 3
                i32.ne
                if  ;; label = @7
                  local.get 0
                  i32.load offset=8
                  local.tee 2
                  local.get 3
                  i32.store offset=12
                  local.get 3
                  local.get 2
                  i32.store offset=8
                  br 4 (;@3;)
                end
                local.get 0
                i32.load offset=20
                local.tee 4
                if (result i32)  ;; label = @7
                  local.get 0
                  i32.const 20
                  i32.add
                else
                  local.get 0
                  i32.load offset=16
                  local.tee 4
                  i32.eqz
                  br_if 3 (;@4;)
                  local.get 0
                  i32.const 16
                  i32.add
                end
                local.set 2
                loop  ;; label = @7
                  local.get 2
                  local.set 7
                  local.get 4
                  local.tee 3
                  i32.const 20
                  i32.add
                  local.set 2
                  local.get 3
                  i32.load offset=20
                  local.tee 4
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 16
                  i32.add
                  local.set 2
                  local.get 3
                  i32.load offset=16
                  local.tee 4
                  br_if 0 (;@7;)
                end
                local.get 7
                i32.const 0
                i32.store
                br 3 (;@3;)
              end
              local.get 5
              i32.load offset=4
              local.tee 2
              i32.const 3
              i32.and
              i32.const 3
              i32.ne
              br_if 3 (;@2;)
              i32.const 88444
              local.get 1
              i32.store
              local.get 5
              local.get 2
              i32.const -2
              i32.and
              i32.store offset=4
              local.get 0
              local.get 1
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 5
              local.get 1
              i32.store
              return
            end
            local.get 4
            local.get 3
            i32.store offset=12
            local.get 3
            local.get 4
            i32.store offset=8
            br 2 (;@2;)
          end
          i32.const 0
          local.set 3
        end
        local.get 6
        i32.eqz
        br_if 0 (;@2;)
        block  ;; label = @3
          local.get 0
          i32.load offset=28
          local.tee 2
          i32.const 2
          i32.shl
          local.tee 4
          i32.load offset=88740
          local.get 0
          i32.eq
          if  ;; label = @4
            local.get 4
            i32.const 88740
            i32.add
            local.get 3
            i32.store
            local.get 3
            br_if 1 (;@3;)
            i32.const 88440
            i32.const 88440
            i32.load
            i32.const -2
            local.get 2
            i32.rotl
            i32.and
            i32.store
            br 2 (;@2;)
          end
          block  ;; label = @4
            local.get 0
            local.get 6
            i32.load offset=16
            i32.eq
            if  ;; label = @5
              local.get 6
              local.get 3
              i32.store offset=16
              br 1 (;@4;)
            end
            local.get 6
            local.get 3
            i32.store offset=20
          end
          local.get 3
          i32.eqz
          br_if 1 (;@2;)
        end
        local.get 3
        local.get 6
        i32.store offset=24
        local.get 0
        i32.load offset=16
        local.tee 2
        if  ;; label = @3
          local.get 3
          local.get 2
          i32.store offset=16
          local.get 2
          local.get 3
          i32.store offset=24
        end
        local.get 0
        i32.load offset=20
        local.tee 2
        i32.eqz
        br_if 0 (;@2;)
        local.get 3
        local.get 2
        i32.store offset=20
        local.get 2
        local.get 3
        i32.store offset=24
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              local.get 5
              i32.load offset=4
              local.tee 2
              i32.const 2
              i32.and
              i32.eqz
              if  ;; label = @6
                i32.const 88460
                i32.load
                local.get 5
                i32.eq
                if  ;; label = @7
                  i32.const 88460
                  local.get 0
                  i32.store
                  i32.const 88448
                  i32.const 88448
                  i32.load
                  local.get 1
                  i32.add
                  local.tee 1
                  i32.store
                  local.get 0
                  local.get 1
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get 0
                  i32.const 88456
                  i32.load
                  i32.ne
                  br_if 6 (;@1;)
                  i32.const 88444
                  i32.const 0
                  i32.store
                  i32.const 88456
                  i32.const 0
                  i32.store
                  return
                end
                i32.const 88456
                i32.load
                local.tee 8
                local.get 5
                i32.eq
                if  ;; label = @7
                  i32.const 88456
                  local.get 0
                  i32.store
                  i32.const 88444
                  i32.const 88444
                  i32.load
                  local.get 1
                  i32.add
                  local.tee 1
                  i32.store
                  local.get 0
                  local.get 1
                  i32.const 1
                  i32.or
                  i32.store offset=4
                  local.get 0
                  local.get 1
                  i32.add
                  local.get 1
                  i32.store
                  return
                end
                local.get 2
                i32.const -8
                i32.and
                local.get 1
                i32.add
                local.set 1
                local.get 5
                i32.load offset=12
                local.set 3
                local.get 2
                i32.const 255
                i32.le_u
                if  ;; label = @7
                  local.get 5
                  i32.load offset=8
                  local.tee 4
                  local.get 3
                  i32.eq
                  if  ;; label = @8
                    i32.const 88436
                    i32.const 88436
                    i32.load
                    i32.const -2
                    local.get 2
                    i32.const 3
                    i32.shr_u
                    i32.rotl
                    i32.and
                    i32.store
                    br 5 (;@3;)
                  end
                  local.get 4
                  local.get 3
                  i32.store offset=12
                  local.get 3
                  local.get 4
                  i32.store offset=8
                  br 4 (;@3;)
                end
                local.get 5
                i32.load offset=24
                local.set 6
                local.get 3
                local.get 5
                i32.ne
                if  ;; label = @7
                  local.get 5
                  i32.load offset=8
                  local.tee 2
                  local.get 3
                  i32.store offset=12
                  local.get 3
                  local.get 2
                  i32.store offset=8
                  br 3 (;@4;)
                end
                local.get 5
                i32.load offset=20
                local.tee 4
                if (result i32)  ;; label = @7
                  local.get 5
                  i32.const 20
                  i32.add
                else
                  local.get 5
                  i32.load offset=16
                  local.tee 4
                  i32.eqz
                  br_if 2 (;@5;)
                  local.get 5
                  i32.const 16
                  i32.add
                end
                local.set 2
                loop  ;; label = @7
                  local.get 2
                  local.set 7
                  local.get 4
                  local.tee 3
                  i32.const 20
                  i32.add
                  local.set 2
                  local.get 3
                  i32.load offset=20
                  local.tee 4
                  br_if 0 (;@7;)
                  local.get 3
                  i32.const 16
                  i32.add
                  local.set 2
                  local.get 3
                  i32.load offset=16
                  local.tee 4
                  br_if 0 (;@7;)
                end
                local.get 7
                i32.const 0
                i32.store
                br 2 (;@4;)
              end
              local.get 5
              local.get 2
              i32.const -2
              i32.and
              i32.store offset=4
              local.get 0
              local.get 1
              i32.const 1
              i32.or
              i32.store offset=4
              local.get 0
              local.get 1
              i32.add
              local.get 1
              i32.store
              br 3 (;@2;)
            end
            i32.const 0
            local.set 3
          end
          local.get 6
          i32.eqz
          br_if 0 (;@3;)
          block  ;; label = @4
            local.get 5
            i32.load offset=28
            local.tee 2
            i32.const 2
            i32.shl
            local.tee 4
            i32.load offset=88740
            local.get 5
            i32.eq
            if  ;; label = @5
              local.get 4
              i32.const 88740
              i32.add
              local.get 3
              i32.store
              local.get 3
              br_if 1 (;@4;)
              i32.const 88440
              i32.const 88440
              i32.load
              i32.const -2
              local.get 2
              i32.rotl
              i32.and
              i32.store
              br 2 (;@3;)
            end
            block  ;; label = @5
              local.get 5
              local.get 6
              i32.load offset=16
              i32.eq
              if  ;; label = @6
                local.get 6
                local.get 3
                i32.store offset=16
                br 1 (;@5;)
              end
              local.get 6
              local.get 3
              i32.store offset=20
            end
            local.get 3
            i32.eqz
            br_if 1 (;@3;)
          end
          local.get 3
          local.get 6
          i32.store offset=24
          local.get 5
          i32.load offset=16
          local.tee 2
          if  ;; label = @4
            local.get 3
            local.get 2
            i32.store offset=16
            local.get 2
            local.get 3
            i32.store offset=24
          end
          local.get 5
          i32.load offset=20
          local.tee 2
          i32.eqz
          br_if 0 (;@3;)
          local.get 3
          local.get 2
          i32.store offset=20
          local.get 2
          local.get 3
          i32.store offset=24
        end
        local.get 0
        local.get 1
        i32.const 1
        i32.or
        i32.store offset=4
        local.get 0
        local.get 1
        i32.add
        local.get 1
        i32.store
        local.get 0
        local.get 8
        i32.ne
        br_if 0 (;@2;)
        i32.const 88444
        local.get 1
        i32.store
        return
      end
      local.get 1
      i32.const 255
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 248
        i32.and
        i32.const 88476
        i32.add
        local.set 2
        block (result i32)  ;; label = @3
          i32.const 88436
          i32.load
          local.tee 3
          i32.const 1
          local.get 1
          i32.const 3
          i32.shr_u
          i32.shl
          local.tee 1
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 88436
            local.get 1
            local.get 3
            i32.or
            i32.store
            local.get 2
            br 1 (;@3;)
          end
          local.get 2
          i32.load offset=8
        end
        local.set 1
        local.get 2
        local.get 0
        i32.store offset=8
        local.get 1
        local.get 0
        i32.store offset=12
        local.get 0
        local.get 2
        i32.store offset=12
        local.get 0
        local.get 1
        i32.store offset=8
        return
      end
      i32.const 31
      local.set 3
      local.get 1
      i32.const 16777215
      i32.le_u
      if  ;; label = @2
        local.get 1
        i32.const 38
        local.get 1
        i32.const 8
        i32.shr_u
        i32.clz
        local.tee 2
        i32.sub
        i32.shr_u
        i32.const 1
        i32.and
        local.get 2
        i32.const 1
        i32.shl
        i32.or
        i32.const 62
        i32.xor
        local.set 3
      end
      local.get 0
      local.get 3
      i32.store offset=28
      local.get 0
      i64.const 0
      i64.store offset=16 align=4
      local.get 3
      i32.const 2
      i32.shl
      i32.const 88740
      i32.add
      local.set 2
      block  ;; label = @2
        block  ;; label = @3
          i32.const 88440
          i32.load
          local.tee 4
          i32.const 1
          local.get 3
          i32.shl
          local.tee 7
          i32.and
          i32.eqz
          if  ;; label = @4
            i32.const 88440
            local.get 4
            local.get 7
            i32.or
            i32.store
            local.get 2
            local.get 0
            i32.store
            local.get 0
            local.get 2
            i32.store offset=24
            br 1 (;@3;)
          end
          local.get 1
          i32.const 25
          local.get 3
          i32.const 1
          i32.shr_u
          i32.sub
          i32.const 0
          local.get 3
          i32.const 31
          i32.ne
          select
          i32.shl
          local.set 3
          local.get 2
          i32.load
          local.set 2
          loop  ;; label = @4
            local.get 2
            local.tee 4
            i32.load offset=4
            i32.const -8
            i32.and
            local.get 1
            i32.eq
            br_if 2 (;@2;)
            local.get 3
            i32.const 29
            i32.shr_u
            local.set 2
            local.get 3
            i32.const 1
            i32.shl
            local.set 3
            local.get 4
            local.get 2
            i32.const 4
            i32.and
            i32.add
            local.tee 7
            i32.load offset=16
            local.tee 2
            br_if 0 (;@4;)
          end
          local.get 7
          local.get 0
          i32.store offset=16
          local.get 0
          local.get 4
          i32.store offset=24
        end
        local.get 0
        local.get 0
        i32.store offset=12
        local.get 0
        local.get 0
        i32.store offset=8
        return
      end
      local.get 4
      i32.load offset=8
      local.tee 1
      local.get 0
      i32.store offset=12
      local.get 4
      local.get 0
      i32.store offset=8
      local.get 0
      i32.const 0
      i32.store offset=24
      local.get 0
      local.get 4
      i32.store offset=12
      local.get 0
      local.get 1
      i32.store offset=8
    end)
  ;; Function 773
  ;; Direct call path from QTS_bjson_encode
  ;; Direct callers in the API: QTS_bjson_encode
  (func $via_QTS_bjson_encode_773 (type 0) (param i32 i32)
    (local i32 i32 i32 i32)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=4
      local.set 1
      local.get 2
      i32.load offset=8
      local.set 4
      local.get 2
      i32.load offset=12
      local.set 5
      local.get 2
      i32.load offset=16
      local.set 2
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 4
        i32.const 16
        i32.add
        local.set 5
        local.get 4
        i32.load offset=4
        local.set 4
        local.get 1
        i32.load
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 5
        local.get 2
        local.get 4
        call_indirect (type 0)
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=16
        local.tee 0
        i32.const 16
        i32.add
        local.set 4
        local.get 1
        i32.load offset=12
        local.set 1
        local.get 0
        i32.load offset=4
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 4
        local.get 1
        local.get 0
        call_indirect (type 0)
        i32.const 1
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      return
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 4
    i32.store offset=8
    local.get 3
    local.get 5
    i32.store offset=12
    local.get 3
    local.get 2
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 774
  ;; Direct call path from QTS_bjson_encode
  ;; Direct callers in the API: QTS_bjson_encode
  (func $via_QTS_bjson_encode_774 (type 0) (param i32 i32)
    (local i32 i32 i32 i32)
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
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
      local.set 4
      local.get 3
      i32.load offset=12
      local.set 5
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.const 4
        i32.add
        local.set 5
        local.get 1
        i32.load offset=4
        i32.const 1
        i32.rotl
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 5
        local.get 0
        call $via_QTS_bjson_encode_43
        i32.const 0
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
        i32.const 16
        i32.add
        local.set 3
        local.get 1
        i32.load offset=4
        local.tee 4
        i32.const 0
        i32.lt_s
        local.set 0
      end
      block  ;; label = @2
        local.get 0
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 0
          global.get 1
          select
          local.set 0
          loop  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              i32.const 2147483647
              i32.and
              local.get 0
              i32.le_u
              br_if 3 (;@2;)
              local.get 3
              local.get 0
              i32.const 1
              i32.shl
              i32.add
              i32.load16_u
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 2
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 5
              local.get 4
              call $via_QTS_bjson_encode_27
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 0
              i32.const 1
              i32.add
              local.set 0
              local.get 1
              i32.load offset=4
              local.set 4
              br 1 (;@4;)
            end
          end
        end
        global.get 1
        i32.eqz
        local.get 2
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 5
          local.get 3
          local.get 4
          call $fn_97
          drop
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      return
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
    i32.store offset=4
    local.get 2
    local.get 4
    i32.store offset=8
    local.get 2
    local.get 5
    i32.store offset=12
    local.get 2
    local.get 3
    i32.store offset=16
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store)
  ;; Function 775
  (func $fn_775 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.eqz
    if  ;; label = @1
      local.get 1
      call $malloc
      return
    end
    local.get 1
    i32.const -64
    i32.ge_u
    if  ;; label = @1
      i32.const 88432
      i32.const 48
      i32.store
      i32.const 0
      return
    end
    block (result i32)  ;; label = @1
      i32.const 16
      local.get 1
      i32.const 11
      i32.add
      i32.const -8
      i32.and
      local.get 1
      i32.const 11
      i32.lt_u
      select
      local.set 6
      local.get 0
      i32.const 8
      i32.sub
      local.tee 4
      i32.load offset=4
      local.tee 9
      i32.const -8
      i32.and
      local.set 8
      block  ;; label = @2
        local.get 9
        i32.const 3
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 6
          i32.const 256
          i32.lt_u
          br_if 1 (;@2;)
          local.get 6
          i32.const 4
          i32.add
          local.get 8
          i32.le_u
          if  ;; label = @4
            local.get 4
            local.set 2
            local.get 8
            local.get 6
            i32.sub
            i32.const 88916
            i32.load
            i32.const 1
            i32.shl
            i32.le_u
            br_if 2 (;@2;)
          end
          i32.const 0
          br 2 (;@1;)
        end
        local.get 4
        local.get 8
        i32.add
        local.set 7
        block  ;; label = @3
          local.get 6
          local.get 8
          i32.le_u
          if  ;; label = @4
            local.get 8
            local.get 6
            i32.sub
            local.tee 3
            i32.const 16
            i32.lt_u
            br_if 1 (;@3;)
            local.get 4
            local.get 6
            local.get 9
            i32.const 1
            i32.and
            i32.or
            i32.const 2
            i32.or
            i32.store offset=4
            local.get 4
            local.get 6
            i32.add
            local.tee 2
            local.get 3
            i32.const 3
            i32.or
            i32.store offset=4
            local.get 7
            local.get 7
            i32.load offset=4
            i32.const 1
            i32.or
            i32.store offset=4
            local.get 2
            local.get 3
            call $fn_772
            br 1 (;@3;)
          end
          i32.const 88460
          i32.load
          local.get 7
          i32.eq
          if  ;; label = @4
            i32.const 88448
            i32.load
            local.get 8
            i32.add
            local.tee 8
            local.get 6
            i32.le_u
            br_if 2 (;@2;)
            local.get 4
            local.get 6
            local.get 9
            i32.const 1
            i32.and
            i32.or
            i32.const 2
            i32.or
            i32.store offset=4
            local.get 4
            local.get 6
            i32.add
            local.tee 3
            local.get 8
            local.get 6
            i32.sub
            local.tee 2
            i32.const 1
            i32.or
            i32.store offset=4
            i32.const 88448
            local.get 2
            i32.store
            i32.const 88460
            local.get 3
            i32.store
            br 1 (;@3;)
          end
          i32.const 88456
          i32.load
          local.get 7
          i32.eq
          if  ;; label = @4
            i32.const 88444
            i32.load
            local.get 8
            i32.add
            local.tee 3
            local.get 6
            i32.lt_u
            br_if 2 (;@2;)
            block  ;; label = @5
              local.get 3
              local.get 6
              i32.sub
              local.tee 2
              i32.const 16
              i32.ge_u
              if  ;; label = @6
                local.get 4
                local.get 6
                local.get 9
                i32.const 1
                i32.and
                i32.or
                i32.const 2
                i32.or
                i32.store offset=4
                local.get 4
                local.get 6
                i32.add
                local.tee 8
                local.get 2
                i32.const 1
                i32.or
                i32.store offset=4
                local.get 3
                local.get 4
                i32.add
                local.tee 3
                local.get 2
                i32.store
                local.get 3
                local.get 3
                i32.load offset=4
                i32.const -2
                i32.and
                i32.store offset=4
                br 1 (;@5;)
              end
              local.get 4
              local.get 9
              i32.const 1
              i32.and
              local.get 3
              i32.or
              i32.const 2
              i32.or
              i32.store offset=4
              local.get 3
              local.get 4
              i32.add
              local.tee 2
              local.get 2
              i32.load offset=4
              i32.const 1
              i32.or
              i32.store offset=4
              i32.const 0
              local.set 8
              i32.const 0
              local.set 2
            end
            i32.const 88456
            local.get 8
            i32.store
            i32.const 88444
            local.get 2
            i32.store
            br 1 (;@3;)
          end
          local.get 7
          i32.load offset=4
          local.tee 3
          i32.const 2
          i32.and
          br_if 1 (;@2;)
          local.get 3
          i32.const -8
          i32.and
          local.get 8
          i32.add
          local.tee 11
          local.get 6
          i32.lt_u
          br_if 1 (;@2;)
          local.get 11
          local.get 6
          i32.sub
          local.set 12
          local.get 7
          i32.load offset=12
          local.set 5
          block  ;; label = @4
            local.get 3
            i32.const 255
            i32.le_u
            if  ;; label = @5
              local.get 7
              i32.load offset=8
              local.tee 2
              local.get 5
              i32.eq
              if  ;; label = @6
                i32.const 88436
                i32.const 88436
                i32.load
                i32.const -2
                local.get 3
                i32.const 3
                i32.shr_u
                i32.rotl
                i32.and
                i32.store
                br 2 (;@4;)
              end
              local.get 2
              local.get 5
              i32.store offset=12
              local.get 5
              local.get 2
              i32.store offset=8
              br 1 (;@4;)
            end
            local.get 7
            i32.load offset=24
            local.set 10
            block  ;; label = @5
              local.get 5
              local.get 7
              i32.ne
              if  ;; label = @6
                local.get 7
                i32.load offset=8
                local.tee 2
                local.get 5
                i32.store offset=12
                local.get 5
                local.get 2
                i32.store offset=8
                br 1 (;@5;)
              end
              block  ;; label = @6
                local.get 7
                i32.load offset=20
                local.tee 2
                if (result i32)  ;; label = @7
                  local.get 7
                  i32.const 20
                  i32.add
                else
                  local.get 7
                  i32.load offset=16
                  local.tee 2
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 7
                  i32.const 16
                  i32.add
                end
                local.set 8
                loop  ;; label = @7
                  local.get 8
                  local.set 3
                  local.get 2
                  local.tee 5
                  i32.const 20
                  i32.add
                  local.set 8
                  local.get 2
                  i32.load offset=20
                  local.tee 2
                  br_if 0 (;@7;)
                  local.get 5
                  i32.const 16
                  i32.add
                  local.set 8
                  local.get 5
                  i32.load offset=16
                  local.tee 2
                  br_if 0 (;@7;)
                end
                local.get 3
                i32.const 0
                i32.store
                br 1 (;@5;)
              end
              i32.const 0
              local.set 5
            end
            local.get 10
            i32.eqz
            br_if 0 (;@4;)
            block  ;; label = @5
              local.get 7
              i32.load offset=28
              local.tee 3
              i32.const 2
              i32.shl
              local.tee 2
              i32.load offset=88740
              local.get 7
              i32.eq
              if  ;; label = @6
                local.get 2
                i32.const 88740
                i32.add
                local.get 5
                i32.store
                local.get 5
                br_if 1 (;@5;)
                i32.const 88440
                i32.const 88440
                i32.load
                i32.const -2
                local.get 3
                i32.rotl
                i32.and
                i32.store
                br 2 (;@4;)
              end
              block  ;; label = @6
                local.get 7
                local.get 10
                i32.load offset=16
                i32.eq
                if  ;; label = @7
                  local.get 10
                  local.get 5
                  i32.store offset=16
                  br 1 (;@6;)
                end
                local.get 10
                local.get 5
                i32.store offset=20
              end
              local.get 5
              i32.eqz
              br_if 1 (;@4;)
            end
            local.get 5
            local.get 10
            i32.store offset=24
            local.get 7
            i32.load offset=16
            local.tee 2
            if  ;; label = @5
              local.get 5
              local.get 2
              i32.store offset=16
              local.get 2
              local.get 5
              i32.store offset=24
            end
            local.get 7
            i32.load offset=20
            local.tee 2
            i32.eqz
            br_if 0 (;@4;)
            local.get 5
            local.get 2
            i32.store offset=20
            local.get 2
            local.get 5
            i32.store offset=24
          end
          local.get 12
          i32.const 15
          i32.le_u
          if  ;; label = @4
            local.get 4
            local.get 9
            i32.const 1
            i32.and
            local.get 11
            i32.or
            i32.const 2
            i32.or
            i32.store offset=4
            local.get 4
            local.get 11
            i32.add
            local.tee 2
            local.get 2
            i32.load offset=4
            i32.const 1
            i32.or
            i32.store offset=4
            br 1 (;@3;)
          end
          local.get 4
          local.get 6
          local.get 9
          i32.const 1
          i32.and
          i32.or
          i32.const 2
          i32.or
          i32.store offset=4
          local.get 4
          local.get 6
          i32.add
          local.tee 3
          local.get 12
          i32.const 3
          i32.or
          i32.store offset=4
          local.get 4
          local.get 11
          i32.add
          local.tee 2
          local.get 2
          i32.load offset=4
          i32.const 1
          i32.or
          i32.store offset=4
          local.get 3
          local.get 12
          call $fn_772
        end
        local.get 4
        local.set 2
      end
      local.get 2
    end
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 8
      i32.add
      return
    end
    local.get 1
    call $malloc
    local.tee 4
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 4
    local.get 0
    i32.const -4
    i32.const -8
    local.get 0
    i32.const 4
    i32.sub
    i32.load
    local.tee 2
    i32.const 3
    i32.and
    select
    local.get 2
    i32.const -8
    i32.and
    i32.add
    local.tee 2
    local.get 1
    local.get 1
    local.get 2
    i32.gt_u
    select
    call $fn_213
    drop
    local.get 0
    call $free
    local.get 4)
  ;; Function 776
  (func $fn_776 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 1
      local.get 3
      i32.load offset=8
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
        local.set 2
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        call $fn_66
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 2
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 3
        call $fn_398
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
        local.get 0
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
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store
    i32.const 0)
  ;; Function 777
  ;; Direct call path from QTS_Eval
  ;; Direct callers in the API: QTS_Eval
  (func $via_QTS_Eval_777 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i64 i64)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i64.load offset=12 align=4
      local.set 4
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i64.load offset=208
        local.set 4
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 4
        i32.const 0
        i32.const 0
        call $via_QTS_Eval_688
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
    local.get 2
    local.get 4
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i64.const 0)
  ;; Function 778
  ;; Direct call path from QTS_Eval
  ;; Direct callers in the API: QTS_Eval
  (func $via_QTS_Eval_778 (type 0) (param i32 i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    block  ;; label = @1
      local.get 0
      i32.load
      local.tee 2
      i32.load8_u
      i32.const 35
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.load8_u offset=1
      i32.const 33
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      i32.const 2
      i32.add
      local.set 2
      loop  ;; label = @2
        local.get 3
        local.get 2
        i32.store offset=12
        block  ;; label = @3
          loop  ;; label = @4
            local.get 1
            local.get 2
            i32.le_u
            br_if 1 (;@3;)
            block  ;; label = @5
              local.get 2
              i32.load8_u
              local.tee 4
              i32.const 10
              i32.sub
              br_table 2 (;@3;) 0 (;@5;) 0 (;@5;) 2 (;@3;) 0 (;@5;)
            end
            local.get 4
            i32.extend8_s
            i32.const 0
            i32.lt_s
            if  ;; label = @5
              local.get 2
              i32.const 6
              local.get 3
              i32.const 12
              i32.add
              call $fn_78
              local.set 4
              local.get 3
              i32.load offset=12
              local.set 2
              local.get 4
              i32.const -2
              i32.and
              i32.const 8232
              i32.eq
              br_if 2 (;@3;)
              local.get 4
              i32.const -1
              i32.ne
              br_if 1 (;@4;)
            end
          end
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 2
      i32.store
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
  ;; Function 779
  ;; Initial table slot: 46, 76
  (func $fn_779 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    local.get 5
    i64.load
    local.tee 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 1)
  ;; Function 780
  ;; Direct call path from QTS_Dump
  ;; Direct callers in the API: QTS_Dump
  (func $via_QTS_Dump_780 (type 27) (param i32 i32 i32 i32) (result i64)
    (local i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 1
      i32.load
      local.set 0
      local.get 1
      i32.load offset=8
      local.set 2
      local.get 1
      i32.load offset=12
      local.set 4
      local.get 1
      i64.load offset=16 align=4
      local.set 6
      local.get 1
      i32.load offset=4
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
        i32.const 96
        i32.sub
        local.tee 4
        global.set 0
        local.get 4
        i32.const 24
        i32.add
        i32.const 0
        i32.const 72
        memory.fill
        local.get 4
        local.get 1
        i32.store offset=52
        local.get 4
        local.get 3
        i32.store offset=12
        local.get 4
        local.get 0
        i32.store offset=8
        local.get 4
        local.get 1
        local.get 2
        i32.add
        local.tee 2
        i32.store offset=56
        local.get 4
        local.get 1
        i32.store offset=48
        local.get 4
        local.get 1
        i32.store offset=88
        local.get 4
        local.get 1
        i32.store offset=76
        local.get 4
        local.get 1
        i32.store offset=20
        local.get 4
        i32.const 32
        i32.store offset=16
        i64.const 12884901888
        local.set 6
        local.get 4
        i32.const 8
        i32.add
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 1
        call $via_QTS_Dump_171
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.const 1
          local.get 2
          select
          i32.eqz
          br_if 0 (;@3;)
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 1
            call $via_QTS_Dump_472
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 6
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            i64.const -4294967296
            i64.and
            i64.const 25769803776
            i64.eq
            br_if 1 (;@3;)
            local.get 4
            i32.load offset=16
            i32.const -86
            i32.eq
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 1
            i32.const 17078
            i32.const 0
            call $via_QTS_Dump_28
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          call $fn_20
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.const 16
          i32.add
          local.set 1
          local.get 4
          i32.const 8
          i32.add
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $via_QTS_Dump_270
          i32.const 4
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 6
        i64.const 25769803776
        global.get 1
        select
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 4
        i32.const 96
        i32.add
        global.set 0
        local.get 6
        return
      end
      unreachable
    end
    local.set 3
    global.get 2
    i32.load
    local.get 3
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 3
    local.get 0
    i32.store
    local.get 3
    local.get 1
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    local.get 3
    local.get 6
    i64.store offset=16 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i64.const 0)
  ;; Function 781
  (func $fn_781 (type 52) (param i32 i64 i32 i32)
    (local i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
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
      i32.load offset=20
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
        local.set 5
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 4
          i32.load16_u offset=6
          local.get 3
          i32.ne
          br_if 1 (;@2;)
          local.get 4
          i32.load offset=32
          local.tee 4
          i32.eqz
          br_if 1 (;@2;)
          local.get 4
          i64.load
          local.tee 1
          i64.const -12884901888
          i64.ge_u
          local.set 3
        end
        local.get 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 1
          i32.wrap_i64
          global.get 1
          select
          local.set 3
          global.get 1
          i32.eqz
          local.get 5
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            local.get 2
            call_indirect (type 0)
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i64.load offset=8
          local.tee 1
          i64.const -12884901888
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 3
          local.get 2
          call_indirect (type 0)
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      return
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
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store)
  ;; Function 782
  (func $fn_782 (type 18) (param i32 i64 i32)
    (local i32 i32)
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
        local.set 4
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.const -4294967296
          i64.lt_u
          br_if 1 (;@2;)
          local.get 1
          i32.wrap_i64
          local.tee 3
          i32.load16_u offset=6
          local.get 2
          i32.ne
          br_if 1 (;@2;)
          local.get 3
          i32.load offset=32
          local.tee 3
          i32.eqz
          local.tee 2
          br_if 1 (;@2;)
          local.get 3
          i64.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_35
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i64.load offset=8
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_35
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 16
          i32.add
          local.set 2
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 4
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 3
          local.get 0
          call_indirect (type 0)
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
      end
      return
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
    i32.store)
  ;; Function 783
  (func $fn_783 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    local.get 0
    i32.const 48
    i32.sub
    local.tee 4
    i32.const 10
    i32.ge_u
    if (result i32)  ;; label = @1
      local.get 0
      i32.const 65
      i32.sub
      local.get 3
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 55
        i32.sub
        return
      end
      local.get 2
      local.get 0
      i32.const 87
      i32.sub
      local.get 0
      i32.const 97
      i32.sub
      local.get 1
      i32.ge_u
      select
    else
      local.get 4
    end)
  ;; Function 784
  (func $fn_784 (type 39) (param i32 i64 i64 i32) (result i32)
    (local i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 24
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
      i64.load offset=12 align=4
      local.set 2
      local.get 3
      i32.load offset=20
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 1
          i32.wrap_i64
          local.tee 4
          i32.load
          i32.const 1
          i32.add
          local.set 5
          local.get 4
          local.get 5
          i32.store
        end
        local.get 2
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 2
          i32.wrap_i64
          local.tee 4
          i32.load
          i32.const 1
          i32.add
          local.set 5
          local.get 4
          local.get 5
          i32.store
        end
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 2
        local.get 3
        call $fn_163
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
        local.get 0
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
    i64.store offset=12 align=4
    local.get 4
    local.get 3
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 785
  (func $fn_785 (type 3) (param i32 i32) (result i32)
    block  ;; label = @1
      local.get 1
      i32.const 127
      i32.le_u
      br_if 0 (;@1;)
      block  ;; label = @2
        i32.const 89112
        i32.load
        i32.load
        i32.eqz
        if  ;; label = @3
          local.get 1
          i32.const -128
          i32.and
          i32.const 57216
          i32.eq
          br_if 2 (;@1;)
          br 1 (;@2;)
        end
        local.get 1
        i32.const 2047
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 63
          i32.and
          i32.const 128
          i32.or
          i32.store8 offset=1
          local.get 0
          local.get 1
          i32.const 6
          i32.shr_u
          i32.const 192
          i32.or
          i32.store8
          i32.const 2
          return
        end
        local.get 1
        i32.const -8192
        i32.and
        i32.const 57344
        i32.ne
        local.get 1
        i32.const 55296
        i32.ge_u
        i32.and
        i32.eqz
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 63
          i32.and
          i32.const 128
          i32.or
          i32.store8 offset=2
          local.get 0
          local.get 1
          i32.const 12
          i32.shr_u
          i32.const 224
          i32.or
          i32.store8
          local.get 0
          local.get 1
          i32.const 6
          i32.shr_u
          i32.const 63
          i32.and
          i32.const 128
          i32.or
          i32.store8 offset=1
          i32.const 3
          return
        end
        local.get 1
        i32.const 65536
        i32.sub
        i32.const 1048575
        i32.le_u
        if  ;; label = @3
          local.get 0
          local.get 1
          i32.const 63
          i32.and
          i32.const 128
          i32.or
          i32.store8 offset=3
          local.get 0
          local.get 1
          i32.const 18
          i32.shr_u
          i32.const 240
          i32.or
          i32.store8
          local.get 0
          local.get 1
          i32.const 6
          i32.shr_u
          i32.const 63
          i32.and
          i32.const 128
          i32.or
          i32.store8 offset=2
          local.get 0
          local.get 1
          i32.const 12
          i32.shr_u
          i32.const 63
          i32.and
          i32.const 128
          i32.or
          i32.store8 offset=1
          i32.const 4
          return
        end
      end
      i32.const 88432
      i32.const 25
      i32.store
      i32.const -1
      return
    end
    local.get 0
    local.get 1
    i32.store8
    i32.const 1)
  ;; Function 786
  (func $fn_786 (type 71) (param f64 i32) (result f64)
    (local i32 i64)
    local.get 0
    i64.reinterpret_f64
    local.tee 3
    i64.const 52
    i64.shr_u
    i32.wrap_i64
    i32.const 2047
    i32.and
    local.tee 2
    i32.const 2047
    i32.ne
    if (result f64)  ;; label = @1
      local.get 2
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 0
        f64.const 0x0p+0 (;=0;)
        f64.eq
        if (result i32)  ;; label = @3
          i32.const 0
        else
          local.get 0
          f64.const 0x1p+64 (;=1.84467e+19;)
          f64.mul
          local.get 1
          call $fn_786
          local.set 0
          local.get 1
          i32.load
          i32.const -64
          i32.add
        end
        i32.store
        local.get 0
        return
      end
      local.get 1
      local.get 2
      i32.const 1022
      i32.sub
      i32.store
      local.get 3
      i64.const -9218868437227405313
      i64.and
      i64.const 4602678819172646912
      i64.or
      f64.reinterpret_i64
    else
      local.get 0
    end)
  ;; Function 787
  (func $fn_787 (type 19) (param i32 i32 i32 i32)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 2
      local.get 3
      i32.load offset=8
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
        local.set 4
      end
      local.get 1
      local.get 1
      i32.const 9
      i32.sub
      global.get 1
      select
      local.set 1
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              local.get 1
                              br_table 0 (;@13;) 9 (;@4;) 10 (;@3;) 11 (;@2;) 9 (;@4;) 10 (;@3;) 1 (;@12;) 2 (;@11;) 3 (;@10;) 4 (;@9;) 11 (;@2;) 10 (;@3;) 11 (;@2;) 11 (;@2;) 9 (;@4;) 10 (;@3;) 5 (;@8;) 6 (;@7;) 8 (;@5;)
                            end
                            local.get 2
                            local.get 2
                            i32.load
                            local.tee 1
                            i32.const 4
                            i32.add
                            i32.store
                            local.get 0
                            local.get 1
                            i32.load
                            i32.store
                            return
                          end
                          local.get 2
                          local.get 2
                          i32.load
                          local.tee 1
                          i32.const 4
                          i32.add
                          i32.store
                          local.get 0
                          local.get 1
                          i64.load16_s
                          i64.store
                          return
                        end
                        local.get 2
                        local.get 2
                        i32.load
                        local.tee 1
                        i32.const 4
                        i32.add
                        i32.store
                        local.get 0
                        local.get 1
                        i64.load16_u
                        i64.store
                        return
                      end
                      local.get 2
                      local.get 2
                      i32.load
                      local.tee 1
                      i32.const 4
                      i32.add
                      i32.store
                      local.get 0
                      local.get 1
                      i64.load8_s
                      i64.store
                      return
                    end
                    local.get 2
                    local.get 2
                    i32.load
                    local.tee 1
                    i32.const 4
                    i32.add
                    i32.store
                    local.get 0
                    local.get 1
                    i64.load8_u
                    i64.store
                    return
                  end
                  local.get 2
                  local.get 2
                  i32.load
                  i32.const 7
                  i32.add
                  i32.const -8
                  i32.and
                  local.tee 1
                  i32.const 8
                  i32.add
                  i32.store
                  local.get 0
                  local.get 1
                  f64.load
                  f64.store
                  return
                end
              end
              global.get 1
              i32.eqz
              local.get 4
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 2
                local.get 3
                call_indirect (type 0)
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              return
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 2
            i32.load
            local.tee 1
            i32.const 4
            i32.add
            i32.store
            local.get 0
            local.get 1
            i64.load32_s
            i64.store
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          local.get 2
          i32.load
          local.tee 1
          i32.const 4
          i32.add
          i32.store
          local.get 0
          local.get 1
          i64.load32_u
          i64.store
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.const 7
        i32.add
        i32.const -8
        i32.and
        local.tee 1
        i32.const 8
        i32.add
        i32.store
        local.get 0
        local.get 1
        i64.load
        i64.store
      end
      return
    end
    local.set 1
    global.get 2
    i32.load
    local.get 1
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 1
    local.get 0
    i32.store
    local.get 1
    local.get 2
    i32.store offset=4
    local.get 1
    local.get 3
    i32.store offset=8
    global.get 2
    global.get 2
    i32.load
    i32.const 12
    i32.add
    i32.store)
  ;; Function 788
  (func $fn_788 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.tee 3
    i32.load8_s
    i32.const 48
    i32.sub
    local.tee 1
    i32.const 9
    i32.gt_u
    if  ;; label = @1
      i32.const 0
      return
    end
    loop  ;; label = @1
      i32.const -1
      local.set 4
      local.get 2
      i32.const 214748364
      i32.le_u
      if  ;; label = @2
        i32.const -1
        local.get 1
        local.get 2
        i32.const 10
        i32.mul
        local.tee 5
        i32.add
        local.get 1
        local.get 5
        i32.const 2147483647
        i32.xor
        i32.gt_u
        select
        local.set 4
      end
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      local.tee 5
      i32.store
      local.get 3
      i32.load8_s offset=1
      local.get 4
      local.set 2
      local.get 5
      local.set 3
      i32.const 48
      i32.sub
      local.tee 1
      i32.const 10
      i32.lt_u
      br_if 0 (;@1;)
    end
    local.get 2)
  ;; Function 789
  (func $fn_789 (type 43) (param i32 i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 120
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 9
      i32.load
      local.set 0
      local.get 9
      i32.load offset=8
      local.set 2
      local.get 9
      i32.load offset=12
      local.set 3
      local.get 9
      i32.load offset=16
      local.set 4
      local.get 9
      i32.load offset=20
      local.set 5
      local.get 9
      i32.load offset=24
      local.set 6
      local.get 9
      i32.load offset=28
      local.set 7
      local.get 9
      i32.load offset=32
      local.set 8
      local.get 9
      i32.load offset=36
      local.set 10
      local.get 9
      i32.load offset=40
      local.set 11
      local.get 9
      i32.load offset=44
      local.set 12
      local.get 9
      i32.load offset=48
      local.set 13
      local.get 9
      i32.load offset=52
      local.set 14
      local.get 9
      i32.load offset=56
      local.set 15
      local.get 9
      i32.load offset=60
      local.set 16
      local.get 9
      i32.load offset=64
      local.set 17
      local.get 9
      i64.load offset=68 align=4
      local.set 28
      local.get 9
      i32.load offset=76
      local.set 19
      local.get 9
      i32.load offset=80
      local.set 20
      local.get 9
      i32.load offset=84
      local.set 21
      local.get 9
      i32.load offset=88
      local.set 22
      local.get 9
      i32.load offset=92
      local.set 23
      local.get 9
      i32.load offset=96
      local.set 24
      local.get 9
      i32.load offset=100
      local.set 25
      local.get 9
      i32.load offset=104
      local.set 26
      local.get 9
      i32.load offset=108
      local.set 27
      local.get 9
      f64.load offset=112 align=4
      local.set 30
      local.get 9
      i32.load offset=4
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
        local.set 18
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 7
        i32.const -64
        i32.add
        local.tee 10
        global.set 0
        local.get 10
        local.get 1
        i32.store offset=60
        local.get 10
        i32.const 41
        i32.add
        local.set 25
        local.get 10
        i32.const 39
        i32.add
        local.set 26
        local.get 10
        i32.const 40
        i32.add
        local.set 19
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              loop  ;; label = @6
                local.get 7
                i32.const 0
                global.get 1
                select
                local.set 7
                loop  ;; label = @7
                  block  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 1
                      local.set 14
                      local.get 15
                      i32.const 2147483647
                      i32.xor
                      local.get 7
                      i32.lt_s
                      br_if 4 (;@5;)
                      local.get 7
                      local.get 15
                      i32.add
                      local.set 15
                      local.get 1
                      local.tee 7
                      i32.load8_u
                      local.set 8
                    end
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          local.get 8
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            loop  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 8
                                i32.const 255
                                i32.and
                                local.tee 1
                                i32.eqz
                                local.set 8
                              end
                              block  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  block  ;; label = @16
                                    local.get 8
                                    if  ;; label = @17
                                      local.get 7
                                      local.set 1
                                      br 1 (;@16;)
                                    end
                                    local.get 1
                                    i32.const 37
                                    i32.ne
                                    local.tee 1
                                    br_if 2 (;@14;)
                                    local.get 7
                                    local.set 8
                                    loop  ;; label = @17
                                      local.get 8
                                      i32.load8_u offset=1
                                      i32.const 37
                                      i32.ne
                                      if  ;; label = @18
                                        local.get 8
                                        local.set 1
                                        br 2 (;@16;)
                                      end
                                      local.get 7
                                      i32.const 1
                                      i32.add
                                      local.set 7
                                      local.get 8
                                      i32.load8_u offset=2
                                      local.get 8
                                      i32.const 2
                                      i32.add
                                      local.tee 1
                                      local.set 8
                                      i32.const 37
                                      i32.eq
                                      local.tee 12
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  local.get 7
                                  local.get 14
                                  i32.sub
                                  local.tee 7
                                  local.get 15
                                  i32.const 2147483647
                                  i32.xor
                                  local.tee 27
                                  i32.gt_s
                                  local.tee 8
                                  br_if 10 (;@5;)
                                end
                                local.get 0
                                global.get 1
                                i32.const 2
                                i32.eq
                                i32.or
                                i32.const 0
                                global.get 1
                                i32.eqz
                                local.get 18
                                i32.eqz
                                i32.or
                                select
                                if  ;; label = @15
                                  local.get 0
                                  local.get 14
                                  local.get 7
                                  call $fn_95
                                  i32.const 0
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 7
                                  br_if 8 (;@7;)
                                  local.get 10
                                  local.get 1
                                  i32.store offset=60
                                  local.get 1
                                  i32.const 1
                                  i32.add
                                  local.set 7
                                  i32.const -1
                                  local.set 17
                                  block  ;; label = @16
                                    local.get 1
                                    i32.load8_s offset=1
                                    i32.const 48
                                    i32.sub
                                    local.tee 12
                                    i32.const 9
                                    i32.gt_u
                                    br_if 0 (;@16;)
                                    local.get 1
                                    i32.load8_u offset=2
                                    i32.const 36
                                    i32.ne
                                    br_if 0 (;@16;)
                                    local.get 1
                                    i32.const 3
                                    i32.add
                                    local.set 7
                                    i32.const 1
                                    local.set 21
                                    local.get 12
                                    local.set 17
                                  end
                                  local.get 10
                                  local.get 7
                                  i32.store offset=60
                                  i32.const 0
                                  local.set 13
                                  block  ;; label = @16
                                    local.get 7
                                    i32.load8_s
                                    local.tee 8
                                    i32.const 32
                                    i32.sub
                                    local.tee 1
                                    i32.const 31
                                    i32.gt_u
                                    if  ;; label = @17
                                      local.get 7
                                      local.set 12
                                      br 1 (;@16;)
                                    end
                                    local.get 7
                                    local.set 12
                                    i32.const 1
                                    local.get 1
                                    i32.shl
                                    local.tee 1
                                    i32.const 75913
                                    i32.and
                                    i32.eqz
                                    local.tee 11
                                    br_if 0 (;@16;)
                                    loop  ;; label = @17
                                      local.get 10
                                      local.get 7
                                      i32.const 1
                                      i32.add
                                      local.tee 12
                                      i32.store offset=60
                                      local.get 1
                                      local.get 13
                                      i32.or
                                      local.set 13
                                      local.get 7
                                      i32.load8_s offset=1
                                      local.tee 8
                                      i32.const 32
                                      i32.sub
                                      local.tee 1
                                      i32.const 32
                                      i32.ge_u
                                      br_if 1 (;@16;)
                                      local.get 12
                                      local.set 7
                                      i32.const 1
                                      local.get 1
                                      i32.shl
                                      local.tee 1
                                      i32.const 75913
                                      i32.and
                                      local.tee 11
                                      br_if 0 (;@17;)
                                    end
                                  end
                                  block  ;; label = @16
                                    local.get 8
                                    i32.const 42
                                    i32.eq
                                    if  ;; label = @17
                                      block (result i32)  ;; label = @18
                                        block  ;; label = @19
                                          local.get 12
                                          i32.load8_s offset=1
                                          i32.const 48
                                          i32.sub
                                          local.tee 1
                                          i32.const 9
                                          i32.gt_u
                                          local.tee 7
                                          br_if 0 (;@19;)
                                          local.get 12
                                          i32.load8_u offset=2
                                          i32.const 36
                                          i32.ne
                                          local.tee 7
                                          br_if 0 (;@19;)
                                          block (result i32)  ;; label = @20
                                            local.get 0
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 4
                                              local.get 1
                                              i32.const 2
                                              i32.shl
                                              i32.add
                                              i32.const 10
                                              i32.store
                                              i32.const 0
                                              br 1 (;@20;)
                                            end
                                            local.get 3
                                            local.get 1
                                            i32.const 3
                                            i32.shl
                                            i32.add
                                            i32.load
                                          end
                                          local.set 16
                                          local.get 12
                                          i32.const 3
                                          i32.add
                                          local.set 1
                                          i32.const 1
                                          br 1 (;@18;)
                                        end
                                        local.get 21
                                        br_if 7 (;@11;)
                                        local.get 12
                                        i32.const 1
                                        i32.add
                                        local.set 1
                                        local.get 0
                                        i32.eqz
                                        if  ;; label = @19
                                          local.get 10
                                          local.get 1
                                          i32.store offset=60
                                          i32.const 0
                                          local.set 21
                                          i32.const 0
                                          local.set 16
                                          br 3 (;@16;)
                                        end
                                        local.get 2
                                        local.get 2
                                        i32.load
                                        local.tee 7
                                        i32.const 4
                                        i32.add
                                        i32.store
                                        local.get 7
                                        i32.load
                                        local.set 16
                                        i32.const 0
                                      end
                                      local.set 21
                                      local.get 10
                                      local.get 1
                                      i32.store offset=60
                                      local.get 16
                                      i32.const 0
                                      i32.ge_s
                                      br_if 1 (;@16;)
                                      i32.const 0
                                      local.get 16
                                      i32.sub
                                      local.set 16
                                      local.get 13
                                      i32.const 8192
                                      i32.or
                                      local.set 13
                                      br 1 (;@16;)
                                    end
                                    local.get 10
                                    i32.const 60
                                    i32.add
                                    call $fn_788
                                    local.tee 16
                                    i32.const 0
                                    i32.lt_s
                                    br_if 11 (;@5;)
                                    local.get 10
                                    i32.load offset=60
                                    local.set 1
                                  end
                                  i32.const 0
                                  local.set 7
                                  i32.const -1
                                  local.set 11
                                  block (result i32)  ;; label = @16
                                    i32.const 0
                                    local.get 1
                                    i32.load8_u
                                    i32.const 46
                                    i32.ne
                                    br_if 0 (;@16;)
                                    drop
                                    local.get 1
                                    i32.load8_u offset=1
                                    i32.const 42
                                    i32.eq
                                    if  ;; label = @17
                                      block (result i32)  ;; label = @18
                                        block  ;; label = @19
                                          local.get 1
                                          i32.load8_s offset=2
                                          i32.const 48
                                          i32.sub
                                          local.tee 12
                                          i32.const 9
                                          i32.gt_u
                                          local.tee 8
                                          br_if 0 (;@19;)
                                          local.get 1
                                          i32.load8_u offset=3
                                          i32.const 36
                                          i32.ne
                                          local.tee 8
                                          br_if 0 (;@19;)
                                          local.get 1
                                          i32.const 4
                                          i32.add
                                          local.set 1
                                          block (result i32)  ;; label = @20
                                            local.get 0
                                            i32.eqz
                                            if  ;; label = @21
                                              local.get 12
                                              i32.const 2
                                              i32.shl
                                              local.get 4
                                              i32.add
                                              i32.const 10
                                              i32.store
                                              i32.const 0
                                              br 1 (;@20;)
                                            end
                                            local.get 12
                                            i32.const 3
                                            i32.shl
                                            local.get 3
                                            i32.add
                                            i32.load
                                          end
                                          br 1 (;@18;)
                                        end
                                        local.get 21
                                        br_if 7 (;@11;)
                                        local.get 1
                                        i32.const 2
                                        i32.add
                                        local.set 1
                                        i32.const 0
                                        local.get 0
                                        i32.eqz
                                        br_if 0 (;@18;)
                                        drop
                                        local.get 2
                                        local.get 2
                                        i32.load
                                        local.tee 12
                                        i32.const 4
                                        i32.add
                                        i32.store
                                        local.get 12
                                        i32.load
                                      end
                                      local.set 11
                                      local.get 10
                                      local.get 1
                                      i32.store offset=60
                                      local.get 11
                                      i32.const 0
                                      i32.ge_s
                                      br 1 (;@16;)
                                    end
                                    local.get 10
                                    local.get 1
                                    i32.const 1
                                    i32.add
                                    i32.store offset=60
                                    local.get 10
                                    i32.const 60
                                    i32.add
                                    call $fn_788
                                    local.set 11
                                    local.get 10
                                    i32.load offset=60
                                    local.set 1
                                    i32.const 1
                                  end
                                  local.set 22
                                  loop  ;; label = @16
                                    local.get 7
                                    local.set 23
                                    i32.const 28
                                    local.set 12
                                    local.get 1
                                    local.set 20
                                    local.get 1
                                    i32.load8_s
                                    local.tee 7
                                    i32.const 123
                                    i32.sub
                                    i32.const -58
                                    i32.lt_u
                                    br_if 12 (;@4;)
                                    local.get 1
                                    i32.const 1
                                    i32.add
                                    local.set 1
                                    local.get 23
                                    i32.const 58
                                    i32.mul
                                    local.get 7
                                    i32.add
                                    i32.const 86319
                                    i32.add
                                    i32.load8_u
                                    local.tee 7
                                    i32.const 1
                                    i32.sub
                                    i32.const 255
                                    i32.and
                                    i32.const 8
                                    i32.lt_u
                                    br_if 0 (;@16;)
                                  end
                                  local.get 10
                                  local.get 1
                                  i32.store offset=60
                                  local.get 7
                                  i32.const 27
                                  i32.ne
                                  local.set 8
                                end
                                block  ;; label = @15
                                  local.get 8
                                  global.get 1
                                  i32.const 2
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 7
                                      i32.eqz
                                      br_if 13 (;@4;)
                                      local.get 17
                                      i32.const 0
                                      i32.ge_s
                                      if  ;; label = @18
                                        local.get 0
                                        i32.eqz
                                        local.tee 8
                                        if  ;; label = @19
                                          local.get 17
                                          i32.const 2
                                          i32.shl
                                          local.get 4
                                          i32.add
                                          local.tee 8
                                          local.get 7
                                          i32.store
                                          br 13 (;@6;)
                                        end
                                        local.get 10
                                        local.get 17
                                        i32.const 3
                                        i32.shl
                                        local.get 3
                                        i32.add
                                        local.tee 7
                                        i64.load
                                        local.tee 28
                                        i64.store offset=48
                                        br 3 (;@15;)
                                      end
                                      local.get 0
                                      i32.eqz
                                      br_if 9 (;@8;)
                                      local.get 10
                                      i32.const 48
                                      i32.add
                                      local.set 8
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 18
                                    i32.const 1
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 8
                                      local.get 7
                                      local.get 2
                                      local.get 6
                                      call $fn_787
                                      i32.const 1
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    br_if 1 (;@15;)
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 17
                                    i32.const 0
                                    i32.ge_s
                                    br_if 12 (;@4;)
                                    i32.const 0
                                    local.set 7
                                    local.get 0
                                    i32.eqz
                                    local.tee 8
                                    br_if 9 (;@7;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 0
                                  i32.load8_u
                                  i32.const 32
                                  i32.and
                                  br_if 12 (;@3;)
                                  local.get 13
                                  i32.const -65537
                                  i32.and
                                  local.tee 8
                                  local.get 13
                                  local.get 13
                                  i32.const 8192
                                  i32.and
                                  select
                                  local.set 13
                                  i32.const 0
                                  local.set 17
                                  i32.const 4392
                                  local.set 24
                                  local.get 20
                                  i32.load8_u
                                  local.tee 7
                                  i32.extend8_s
                                  local.tee 20
                                  i32.const -45
                                  i32.and
                                  local.get 20
                                  local.get 7
                                  i32.const 15
                                  i32.and
                                  i32.const 3
                                  i32.eq
                                  select
                                  local.get 20
                                  local.get 23
                                  select
                                  local.tee 7
                                  i32.const 88
                                  i32.sub
                                  local.set 20
                                  local.get 19
                                  local.set 12
                                end
                                block  ;; label = @15
                                  block  ;; label = @16
                                    block  ;; label = @17
                                      block  ;; label = @18
                                        global.get 1
                                        i32.eqz
                                        if  ;; label = @19
                                          block  ;; label = @20
                                            block  ;; label = @21
                                              block  ;; label = @22
                                                block  ;; label = @23
                                                  block  ;; label = @24
                                                    block (result i32)  ;; label = @25
                                                      block  ;; label = @26
                                                        block  ;; label = @27
                                                          block  ;; label = @28
                                                            block  ;; label = @29
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    local.get 20
                                                                    br_table 4 (;@28;) 23 (;@9;) 23 (;@9;) 23 (;@9;) 23 (;@9;) 23 (;@9;) 23 (;@9;) 23 (;@9;) 23 (;@9;) 17 (;@15;) 23 (;@9;) 9 (;@23;) 6 (;@26;) 17 (;@15;) 17 (;@15;) 17 (;@15;) 23 (;@9;) 6 (;@26;) 23 (;@9;) 23 (;@9;) 23 (;@9;) 23 (;@9;) 2 (;@30;) 5 (;@27;) 3 (;@29;) 23 (;@9;) 23 (;@9;) 10 (;@22;) 23 (;@9;) 1 (;@31;) 23 (;@9;) 23 (;@9;) 4 (;@28;) 0 (;@32;)
                                                                  end
                                                                  block  ;; label = @32
                                                                    local.get 7
                                                                    i32.const 65
                                                                    i32.sub
                                                                    local.tee 20
                                                                    br_table 17 (;@15;) 23 (;@9;) 11 (;@21;) 23 (;@9;) 17 (;@15;) 17 (;@15;) 17 (;@15;) 0 (;@32;)
                                                                  end
                                                                  local.get 7
                                                                  i32.const 83
                                                                  i32.eq
                                                                  local.tee 7
                                                                  br_if 11 (;@20;)
                                                                  br 22 (;@9;)
                                                                end
                                                                local.get 10
                                                                i64.load offset=48
                                                                local.set 29
                                                                i32.const 4392
                                                                br 5 (;@25;)
                                                              end
                                                              i32.const 0
                                                              local.set 7
                                                              block  ;; label = @30
                                                                block  ;; label = @31
                                                                  block  ;; label = @32
                                                                    block  ;; label = @33
                                                                      block  ;; label = @34
                                                                        block  ;; label = @35
                                                                          block  ;; label = @36
                                                                            local.get 23
                                                                            br_table 0 (;@36;) 1 (;@35;) 2 (;@34;) 3 (;@33;) 4 (;@32;) 29 (;@7;) 5 (;@31;) 6 (;@30;) 29 (;@7;)
                                                                          end
                                                                          local.get 10
                                                                          i32.load offset=48
                                                                          local.tee 8
                                                                          local.get 15
                                                                          i32.store
                                                                          br 28 (;@7;)
                                                                        end
                                                                        local.get 10
                                                                        i32.load offset=48
                                                                        local.tee 8
                                                                        local.get 15
                                                                        i32.store
                                                                        br 27 (;@7;)
                                                                      end
                                                                      local.get 10
                                                                      i32.load offset=48
                                                                      local.tee 8
                                                                      local.get 15
                                                                      i64.extend_i32_s
                                                                      local.tee 28
                                                                      i64.store
                                                                      br 26 (;@7;)
                                                                    end
                                                                    local.get 10
                                                                    i32.load offset=48
                                                                    local.tee 8
                                                                    local.get 15
                                                                    i32.store16
                                                                    br 25 (;@7;)
                                                                  end
                                                                  local.get 10
                                                                  i32.load offset=48
                                                                  local.tee 8
                                                                  local.get 15
                                                                  i32.store8
                                                                  br 24 (;@7;)
                                                                end
                                                                local.get 10
                                                                i32.load offset=48
                                                                local.tee 8
                                                                local.get 15
                                                                i32.store
                                                                br 23 (;@7;)
                                                              end
                                                              local.get 10
                                                              i32.load offset=48
                                                              local.tee 8
                                                              local.get 15
                                                              i64.extend_i32_s
                                                              local.tee 28
                                                              i64.store
                                                              br 22 (;@7;)
                                                            end
                                                            i32.const 8
                                                            local.get 11
                                                            local.get 11
                                                            i32.const 8
                                                            i32.le_u
                                                            select
                                                            local.set 11
                                                            local.get 13
                                                            i32.const 8
                                                            i32.or
                                                            local.set 13
                                                            i32.const 120
                                                            local.set 7
                                                          end
                                                          local.get 19
                                                          local.set 1
                                                          local.get 7
                                                          i32.const 32
                                                          i32.and
                                                          local.set 14
                                                          local.get 10
                                                          i64.load offset=48
                                                          local.tee 29
                                                          local.tee 28
                                                          i64.const 0
                                                          i64.ne
                                                          if  ;; label = @28
                                                            loop  ;; label = @29
                                                              local.get 1
                                                              i32.const 1
                                                              i32.sub
                                                              local.tee 1
                                                              local.get 14
                                                              local.get 28
                                                              i32.wrap_i64
                                                              i32.const 15
                                                              i32.and
                                                              i32.load8_u offset=86848
                                                              i32.or
                                                              i32.store8
                                                              local.get 28
                                                              i64.const 4
                                                              i64.shr_u
                                                              local.tee 28
                                                              i64.const 0
                                                              i64.ne
                                                              br_if 0 (;@29;)
                                                            end
                                                          end
                                                          local.get 1
                                                          local.set 14
                                                          local.get 29
                                                          i64.eqz
                                                          local.tee 8
                                                          local.get 13
                                                          i32.const 8
                                                          i32.and
                                                          i32.eqz
                                                          i32.or
                                                          br_if 3 (;@24;)
                                                          local.get 7
                                                          i32.const 4
                                                          i32.shr_u
                                                          i32.const 4392
                                                          i32.add
                                                          local.set 24
                                                          i32.const 2
                                                          local.set 17
                                                          br 3 (;@24;)
                                                        end
                                                        local.get 19
                                                        local.set 1
                                                        local.get 10
                                                        i64.load offset=48
                                                        local.tee 29
                                                        local.tee 28
                                                        i64.const 0
                                                        i64.ne
                                                        if  ;; label = @27
                                                          loop  ;; label = @28
                                                            local.get 1
                                                            i32.const 1
                                                            i32.sub
                                                            local.tee 1
                                                            local.get 28
                                                            i32.wrap_i64
                                                            i32.const 7
                                                            i32.and
                                                            i32.const 48
                                                            i32.or
                                                            i32.store8
                                                            local.get 28
                                                            i64.const 3
                                                            i64.shr_u
                                                            local.tee 28
                                                            i64.const 0
                                                            i64.ne
                                                            br_if 0 (;@28;)
                                                          end
                                                        end
                                                        local.get 1
                                                        local.set 14
                                                        local.get 13
                                                        i32.const 8
                                                        i32.and
                                                        i32.eqz
                                                        local.tee 7
                                                        br_if 2 (;@24;)
                                                        local.get 11
                                                        local.get 25
                                                        local.get 1
                                                        i32.sub
                                                        local.tee 1
                                                        i32.gt_s
                                                        local.set 7
                                                        local.get 11
                                                        local.get 1
                                                        local.get 7
                                                        select
                                                        local.set 11
                                                        br 2 (;@24;)
                                                      end
                                                      local.get 10
                                                      i64.load offset=48
                                                      local.tee 29
                                                      i64.const 0
                                                      i64.lt_s
                                                      if  ;; label = @26
                                                        local.get 10
                                                        i64.const 0
                                                        local.get 29
                                                        i64.sub
                                                        local.tee 29
                                                        i64.store offset=48
                                                        i32.const 1
                                                        local.set 17
                                                        i32.const 4392
                                                        br 1 (;@25;)
                                                      end
                                                      local.get 13
                                                      i32.const 2048
                                                      i32.and
                                                      if  ;; label = @26
                                                        i32.const 1
                                                        local.set 17
                                                        i32.const 4393
                                                        br 1 (;@25;)
                                                      end
                                                      i32.const 4394
                                                      i32.const 4392
                                                      local.get 13
                                                      i32.const 1
                                                      i32.and
                                                      local.tee 17
                                                      select
                                                    end
                                                    local.set 24
                                                    local.get 29
                                                    local.get 19
                                                    call $fn_290
                                                    local.set 14
                                                  end
                                                  local.get 22
                                                  local.get 11
                                                  i32.const 0
                                                  i32.lt_s
                                                  i32.and
                                                  br_if 18 (;@5;)
                                                  local.get 13
                                                  i32.const -65537
                                                  i32.and
                                                  local.get 13
                                                  local.get 22
                                                  select
                                                  local.set 13
                                                  local.get 11
                                                  local.get 29
                                                  i64.const 0
                                                  i64.ne
                                                  i32.or
                                                  i32.eqz
                                                  local.tee 1
                                                  if  ;; label = @24
                                                    local.get 19
                                                    local.set 14
                                                    i32.const 0
                                                    local.set 11
                                                    br 15 (;@9;)
                                                  end
                                                  local.get 11
                                                  local.get 29
                                                  i64.eqz
                                                  local.get 19
                                                  local.get 14
                                                  i32.sub
                                                  i32.add
                                                  local.tee 1
                                                  i32.gt_s
                                                  local.set 7
                                                  local.get 11
                                                  local.get 1
                                                  local.get 7
                                                  select
                                                  local.set 11
                                                  br 14 (;@9;)
                                                end
                                                local.get 10
                                                i32.load8_u offset=48
                                                local.set 7
                                                br 12 (;@10;)
                                              end
                                              local.get 10
                                              i32.load offset=48
                                              local.tee 1
                                              i32.const 22744
                                              local.get 1
                                              select
                                              local.tee 14
                                              i32.const 0
                                              i32.const 2147483647
                                              local.get 11
                                              local.get 11
                                              i32.const 2147483647
                                              i32.ge_u
                                              select
                                              local.tee 7
                                              call $fn_239
                                              local.tee 1
                                              local.get 14
                                              i32.sub
                                              local.get 7
                                              local.get 1
                                              select
                                              local.tee 1
                                              local.get 14
                                              i32.add
                                              local.set 12
                                              local.get 11
                                              i32.const 0
                                              i32.ge_s
                                              local.tee 7
                                              if  ;; label = @22
                                                local.get 8
                                                local.set 13
                                                local.get 1
                                                local.set 11
                                                br 13 (;@9;)
                                              end
                                              local.get 8
                                              local.set 13
                                              local.get 1
                                              local.set 11
                                              local.get 12
                                              i32.load8_u
                                              local.tee 1
                                              br_if 16 (;@5;)
                                              br 12 (;@9;)
                                            end
                                            local.get 10
                                            i64.load offset=48
                                            local.tee 28
                                            i64.const 0
                                            i64.ne
                                            local.tee 7
                                            br_if 2 (;@18;)
                                            i32.const 0
                                            local.set 7
                                            br 10 (;@10;)
                                          end
                                          local.get 11
                                          if  ;; label = @20
                                            local.get 10
                                            i32.load offset=48
                                            local.set 7
                                            br 3 (;@17;)
                                          end
                                          i32.const 0
                                          local.set 7
                                        end
                                        global.get 1
                                        i32.eqz
                                        local.get 18
                                        i32.const 2
                                        i32.eq
                                        i32.or
                                        if  ;; label = @19
                                          local.get 0
                                          i32.const 32
                                          local.get 16
                                          i32.const 0
                                          local.get 13
                                          call $fn_98
                                          i32.const 2
                                          global.get 1
                                          i32.const 1
                                          i32.eq
                                          br_if 18 (;@1;)
                                          drop
                                        end
                                        global.get 1
                                        i32.eqz
                                        br_if 2 (;@16;)
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 10
                                        i32.const 0
                                        i32.store offset=12
                                        local.get 10
                                        local.get 28
                                        i64.store32 offset=8
                                        local.get 10
                                        local.get 10
                                        i32.const 8
                                        i32.add
                                        local.tee 7
                                        i32.store offset=48
                                        i32.const -1
                                        local.set 11
                                      end
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 7
                                      local.set 8
                                      i32.const 0
                                      local.set 7
                                      loop  ;; label = @18
                                        block  ;; label = @19
                                          local.get 8
                                          i32.load
                                          local.tee 14
                                          i32.eqz
                                          br_if 0 (;@19;)
                                          local.get 10
                                          i32.const 4
                                          i32.add
                                          local.get 14
                                          call $fn_785
                                          local.tee 14
                                          i32.const 0
                                          i32.lt_s
                                          br_if 16 (;@3;)
                                          local.get 14
                                          local.get 11
                                          local.get 7
                                          i32.sub
                                          i32.gt_u
                                          br_if 0 (;@19;)
                                          local.get 8
                                          i32.const 4
                                          i32.add
                                          local.set 8
                                          local.get 11
                                          local.get 7
                                          local.get 14
                                          i32.add
                                          local.tee 7
                                          i32.gt_u
                                          br_if 1 (;@18;)
                                        end
                                      end
                                      i32.const 61
                                      local.set 12
                                      local.get 7
                                      i32.const 0
                                      i32.lt_s
                                      local.tee 8
                                      br_if 13 (;@4;)
                                    end
                                    global.get 1
                                    i32.eqz
                                    local.get 18
                                    i32.const 3
                                    i32.eq
                                    i32.or
                                    if  ;; label = @17
                                      local.get 0
                                      i32.const 32
                                      local.get 16
                                      local.get 7
                                      local.get 13
                                      call $fn_98
                                      i32.const 3
                                      global.get 1
                                      i32.const 1
                                      i32.eq
                                      br_if 16 (;@1;)
                                      drop
                                    end
                                    global.get 1
                                    i32.eqz
                                    if  ;; label = @17
                                      local.get 7
                                      i32.eqz
                                      local.tee 8
                                      if  ;; label = @18
                                        i32.const 0
                                        local.set 7
                                        br 2 (;@16;)
                                      end
                                      i32.const 0
                                      local.set 12
                                      local.get 10
                                      i32.load offset=48
                                      local.set 8
                                    end
                                    loop  ;; label = @17
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 8
                                        i32.load
                                        local.tee 14
                                        i32.eqz
                                        local.tee 11
                                        br_if 2 (;@16;)
                                        local.get 10
                                        i32.const 4
                                        i32.add
                                        local.tee 11
                                        local.get 14
                                        call $fn_785
                                        local.tee 14
                                        local.get 12
                                        i32.add
                                        local.tee 12
                                        local.get 7
                                        i32.gt_u
                                        local.tee 17
                                        br_if 2 (;@16;)
                                      end
                                      global.get 1
                                      i32.eqz
                                      local.get 18
                                      i32.const 4
                                      i32.eq
                                      i32.or
                                      if  ;; label = @18
                                        local.get 0
                                        local.get 11
                                        local.get 14
                                        call $fn_95
                                        i32.const 4
                                        global.get 1
                                        i32.const 1
                                        i32.eq
                                        br_if 17 (;@1;)
                                        drop
                                      end
                                      global.get 1
                                      i32.eqz
                                      if  ;; label = @18
                                        local.get 8
                                        i32.const 4
                                        i32.add
                                        local.set 8
                                        local.get 7
                                        local.get 12
                                        i32.gt_u
                                        local.tee 14
                                        br_if 1 (;@17;)
                                      end
                                    end
                                  end
                                  local.get 8
                                  local.get 13
                                  i32.const 8192
                                  i32.xor
                                  global.get 1
                                  select
                                  local.set 8
                                  global.get 1
                                  i32.eqz
                                  local.get 18
                                  i32.const 5
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 0
                                    i32.const 32
                                    local.get 16
                                    local.get 7
                                    local.get 8
                                    call $fn_98
                                    i32.const 5
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 16
                                    local.get 7
                                    local.get 7
                                    local.get 16
                                    i32.lt_s
                                    local.tee 8
                                    select
                                    local.set 7
                                    br 9 (;@7;)
                                  end
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 22
                                  local.get 11
                                  i32.const 0
                                  i32.lt_s
                                  i32.and
                                  local.tee 8
                                  br_if 10 (;@5;)
                                  local.get 10
                                  f64.load offset=48
                                  local.set 30
                                  i32.const 61
                                  local.set 12
                                end
                                global.get 1
                                i32.eqz
                                local.get 18
                                i32.const 6
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 0
                                  local.get 30
                                  local.get 16
                                  local.get 11
                                  local.get 13
                                  local.get 7
                                  local.get 5
                                  call_indirect (type 55)
                                  i32.const 6
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 7
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 7
                                  i32.const 0
                                  i32.ge_s
                                  local.tee 8
                                  br_if 8 (;@7;)
                                  br 11 (;@4;)
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 7
                                i32.load8_u offset=1
                                local.set 8
                                local.get 7
                                i32.const 1
                                i32.add
                                local.set 7
                                br 1 (;@13;)
                              end
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            br_if 10 (;@2;)
                            local.get 21
                            i32.eqz
                            local.tee 0
                            br_if 4 (;@8;)
                            i32.const 1
                            local.set 7
                          end
                          loop  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 4
                              local.get 7
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              local.set 0
                            end
                            local.get 0
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 1
                              local.get 3
                              local.get 7
                              i32.const 3
                              i32.shl
                              i32.add
                              global.get 1
                              select
                              local.set 1
                              global.get 1
                              i32.eqz
                              local.get 18
                              i32.const 7
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                local.get 1
                                local.get 0
                                local.get 2
                                local.get 6
                                call $fn_787
                                i32.const 7
                                global.get 1
                                i32.const 1
                                i32.eq
                                br_if 13 (;@1;)
                                drop
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                i32.const 1
                                local.set 15
                                local.get 7
                                i32.const 1
                                i32.add
                                local.tee 7
                                i32.const 10
                                i32.ne
                                local.tee 0
                                br_if 2 (;@12;)
                                br 12 (;@2;)
                              end
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 7
                            i32.const 10
                            i32.ge_u
                            if  ;; label = @13
                              i32.const 1
                              local.set 15
                              br 11 (;@2;)
                            end
                            loop  ;; label = @13
                              local.get 4
                              local.get 7
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.load
                              local.tee 0
                              br_if 2 (;@11;)
                              i32.const 1
                              local.set 15
                              local.get 7
                              i32.const 1
                              i32.add
                              local.tee 7
                              i32.const 10
                              i32.ne
                              br_if 0 (;@13;)
                            end
                            br 10 (;@2;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          i32.const 28
                          local.set 12
                          br 7 (;@4;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 10
                        local.get 7
                        i32.store8 offset=39
                        i32.const 1
                        local.set 11
                        local.get 8
                        local.set 13
                        local.get 26
                        local.set 14
                      end
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 11
                      local.get 12
                      local.get 14
                      i32.sub
                      local.tee 8
                      i32.gt_s
                      local.set 1
                      local.get 11
                      local.get 8
                      local.get 1
                      select
                      local.tee 1
                      local.get 17
                      i32.const 2147483647
                      i32.xor
                      i32.gt_s
                      br_if 4 (;@5;)
                      i32.const 61
                      local.set 12
                      local.get 16
                      local.get 1
                      local.get 17
                      i32.add
                      local.tee 11
                      i32.gt_s
                      local.set 7
                      local.get 27
                      local.get 16
                      local.get 11
                      local.get 7
                      select
                      local.tee 7
                      i32.lt_u
                      local.tee 16
                      br_if 5 (;@4;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 18
                    i32.const 8
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 32
                      local.get 7
                      local.get 11
                      local.get 13
                      call $fn_98
                      i32.const 8
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 18
                    i32.const 9
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 24
                      local.get 17
                      call $fn_95
                      i32.const 9
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    local.get 12
                    local.get 13
                    i32.const 65536
                    i32.xor
                    global.get 1
                    select
                    local.set 12
                    global.get 1
                    i32.eqz
                    local.get 18
                    i32.const 10
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 48
                      local.get 7
                      local.get 11
                      local.get 12
                      call $fn_98
                      i32.const 10
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 18
                    i32.const 11
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 48
                      local.get 1
                      local.get 8
                      i32.const 0
                      call $fn_98
                      i32.const 11
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    local.get 18
                    i32.const 12
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 14
                      local.get 8
                      call $fn_95
                      i32.const 12
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    local.get 1
                    local.get 13
                    i32.const 8192
                    i32.xor
                    global.get 1
                    select
                    local.set 1
                    global.get 1
                    i32.eqz
                    local.get 18
                    i32.const 13
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      i32.const 32
                      local.get 7
                      local.get 11
                      local.get 1
                      call $fn_98
                      i32.const 13
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 10
                      i32.load offset=60
                      local.set 1
                      br 2 (;@7;)
                    end
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i32.const 0
                local.set 15
                br 4 (;@2;)
              end
            end
            local.get 12
            i32.const 61
            global.get 1
            select
            local.set 12
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const 88432
            local.get 12
            i32.store
          end
        end
        local.get 15
        i32.const -1
        global.get 1
        select
        local.set 15
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 10
        i32.const -64
        i32.sub
        global.set 0
        local.get 15
        return
      end
      unreachable
    end
    local.set 9
    global.get 2
    i32.load
    local.get 9
    i32.store
    global.get 2
    global.get 2
    i32.load
    i32.const 4
    i32.add
    i32.store
    global.get 2
    i32.load
    local.tee 9
    local.get 0
    i32.store
    local.get 9
    local.get 1
    i32.store offset=4
    local.get 9
    local.get 2
    i32.store offset=8
    local.get 9
    local.get 3
    i32.store offset=12
    local.get 9
    local.get 4
    i32.store offset=16
    local.get 9
    local.get 5
    i32.store offset=20
    local.get 9
    local.get 6
    i32.store offset=24
    local.get 9
    local.get 7
    i32.store offset=28
    local.get 9
    local.get 8
    i32.store offset=32
    local.get 9
    local.get 10
    i32.store offset=36
    local.get 9
    local.get 11
    i32.store offset=40
    local.get 9
    local.get 12
    i32.store offset=44
    local.get 9
    local.get 13
    i32.store offset=48
    local.get 9
    local.get 14
    i32.store offset=52
    local.get 9
    local.get 15
    i32.store offset=56
    local.get 9
    local.get 16
    i32.store offset=60
    local.get 9
    local.get 17
    i32.store offset=64
    local.get 9
    local.get 28
    i64.store offset=68 align=4
    local.get 9
    local.get 19
    i32.store offset=76
    local.get 9
    local.get 20
    i32.store offset=80
    local.get 9
    local.get 21
    i32.store offset=84
    local.get 9
    local.get 22
    i32.store offset=88
    local.get 9
    local.get 23
    i32.store offset=92
    local.get 9
    local.get 24
    i32.store offset=96
    local.get 9
    local.get 25
    i32.store offset=100
    local.get 9
    local.get 26
    i32.store offset=104
    local.get 9
    local.get 27
    i32.store offset=108
    local.get 9
    local.get 30
    f64.store offset=112 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 120
    i32.add
    i32.store
    i32.const 0)
  ;; Function 790
  (func $fn_790 (type 72) (param f64 f64 i32) (result f64)
    (local f64 f64 i64 i32 i32)
    local.get 0
    i64.reinterpret_f64
    local.tee 5
    i64.const 9223372002495037440
    i64.and
    i64.const 4604249089280835585
    i64.lt_u
    local.tee 6
    i32.eqz
    if  ;; label = @1
      f64.const 0x1.921fb54442d18p-1 (;=0.785398;)
      local.get 0
      f64.abs
      f64.sub
      f64.const 0x1.1a62633145c07p-55 (;=3.06162e-17;)
      local.get 1
      local.get 1
      f64.neg
      local.get 5
      i64.const 0
      i64.ge_s
      local.tee 7
      select
      f64.sub
      f64.add
      local.set 0
      f64.const 0x0p+0 (;=0;)
      local.set 1
    end
    local.get 0
    local.get 0
    local.get 0
    local.get 0
    f64.mul
    local.tee 4
    f64.mul
    local.tee 3
    f64.const 0x1.5555555555563p-2 (;=0.333333;)
    f64.mul
    local.get 4
    local.get 3
    local.get 4
    local.get 4
    f64.mul
    local.tee 3
    local.get 3
    local.get 3
    local.get 3
    local.get 3
    f64.const -0x1.375cbdb605373p-16 (;=-1.85586e-05;)
    f64.mul
    f64.const 0x1.47e88a03792a6p-14 (;=7.81794e-05;)
    f64.add
    f64.mul
    f64.const 0x1.344d8f2f26501p-11 (;=0.000588041;)
    f64.add
    f64.mul
    f64.const 0x1.d6d22c9560328p-9 (;=0.00359208;)
    f64.add
    f64.mul
    f64.const 0x1.664f48406d637p-6 (;=0.0218695;)
    f64.add
    f64.mul
    f64.const 0x1.111111110fe7ap-3 (;=0.133333;)
    f64.add
    local.get 4
    local.get 3
    local.get 3
    local.get 3
    local.get 3
    local.get 3
    f64.const 0x1.b2a7074bf7ad4p-16 (;=2.59073e-05;)
    f64.mul
    f64.const 0x1.2b80f32f0a7e9p-14 (;=7.14072e-05;)
    f64.add
    f64.mul
    f64.const 0x1.026f71a8d1068p-12 (;=0.000246463;)
    f64.add
    f64.mul
    f64.const 0x1.7dbc8fee08315p-10 (;=0.00145621;)
    f64.add
    f64.mul
    f64.const 0x1.226e3e96e8493p-7 (;=0.00886324;)
    f64.add
    f64.mul
    f64.const 0x1.ba1ba1bb341fep-5 (;=0.0539683;)
    f64.add
    f64.mul
    f64.add
    f64.mul
    local.get 1
    f64.add
    f64.mul
    local.get 1
    f64.add
    f64.add
    local.tee 3
    f64.add
    local.set 1
    local.get 6
    i32.eqz
    if  ;; label = @1
      i32.const 1
      local.get 2
      i32.const 1
      i32.shl
      i32.sub
      f64.convert_i32_s
      local.tee 4
      local.get 0
      local.get 3
      local.get 1
      local.get 1
      f64.mul
      local.get 1
      local.get 4
      f64.add
      f64.div
      f64.sub
      f64.add
      local.tee 0
      local.get 0
      f64.add
      f64.sub
      local.tee 0
      local.get 0
      f64.neg
      local.get 7
      select
      return
    end
    local.get 2
    if (result f64)  ;; label = @1
      f64.const -0x1p+0 (;=-1;)
      local.get 1
      f64.div
      local.tee 4
      local.get 4
      i64.reinterpret_f64
      i64.const -4294967296
      i64.and
      f64.reinterpret_i64
      local.tee 4
      local.get 3
      local.get 1
      i64.reinterpret_f64
      i64.const -4294967296
      i64.and
      f64.reinterpret_i64
      local.tee 1
      local.get 0
      f64.sub
      f64.sub
      f64.mul
      local.get 4
      local.get 1
      f64.mul
      f64.const 0x1p+0 (;=1;)
      f64.add
      f64.add
      f64.mul
      local.get 4
      f64.add
    else
      local.get 1
    end)
  ;; Function 791
  (func $fn_791 (type 100) (param i32 i32 f64)
    (local f64 f64)
    local.get 0
    local.get 2
    local.get 2
    f64.mul
    local.tee 4
    f64.store
    local.get 1
    local.get 2
    local.get 2
    f64.const 0x1.0000002p+27 (;=1.34218e+08;)
    f64.mul
    local.tee 3
    local.get 2
    local.get 3
    f64.sub
    f64.add
    local.tee 2
    f64.sub
    local.tee 3
    local.get 3
    f64.mul
    local.get 2
    local.get 2
    f64.add
    local.get 3
    f64.mul
    local.get 2
    local.get 2
    f64.mul
    local.get 4
    f64.sub
    f64.add
    f64.add
    f64.store)
  ;; Function 792
  ;; Initial table slot: 2
  (func $fn_792 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 0
    i32.load offset=84
    local.set 3
    block  ;; label = @1
      local.get 0
      i32.load offset=20
      local.tee 6
      local.get 0
      i32.load offset=28
      local.tee 5
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 5
        i32.store offset=20
        local.get 0
        local.get 5
        local.get 6
        local.get 5
        i32.sub
        local.tee 5
        call $fn_792
        local.get 5
        i32.lt_u
        br_if 1 (;@1;)
      end
      block  ;; label = @2
        local.get 3
        i32.load offset=16
        i32.const 97
        i32.ne
        if  ;; label = @3
          local.get 3
          i32.load
          local.set 4
          br 1 (;@2;)
        end
        local.get 3
        local.get 3
        i32.load offset=4
        local.tee 4
        i32.store
      end
      local.get 3
      i32.load offset=12
      local.get 4
      i32.add
      local.get 1
      local.get 2
      local.get 3
      i32.load offset=8
      local.get 4
      i32.sub
      local.tee 1
      local.get 1
      local.get 2
      i32.gt_u
      select
      local.tee 4
      call $fn_213
      drop
      local.get 3
      local.get 3
      i32.load
      local.get 4
      i32.add
      local.tee 1
      i32.store
      local.get 1
      local.get 3
      i32.load offset=4
      i32.le_u
      br_if 0 (;@1;)
      local.get 3
      local.get 1
      i32.store offset=4
      local.get 3
      i32.load offset=8
      local.tee 2
      local.get 1
      i32.gt_u
      if  ;; label = @2
        local.get 3
        i32.load offset=12
        local.get 1
        i32.add
        i32.const 0
        i32.store8
        local.get 4
        return
      end
      local.get 2
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      i32.const 4
      i32.and
      i32.eqz
      br_if 0 (;@1;)
      local.get 3
      i32.load offset=12
      local.get 2
      i32.add
      i32.const 1
      i32.sub
      i32.const 0
      i32.store8
    end
    local.get 4)
  ;; Function 793
  (func $fn_793 (type 12) (param f64) (result f64)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    local.get 0
    f64.store offset=8
    local.get 0
    local.get 1
    f64.load offset=8
    f64.mul)
  ;; Function 794
  (func $fn_794 (type 28) (param f64 f64) (result f64)
    local.get 1
    f64.const 0x1p+1021 (;=2.24712e+307;)
    f64.mul
    local.get 0
    f64.const -0x1.62066151add8bp+10 (;=-1416.1;)
    f64.add
    call $fn_497
    f64.mul
    f64.const 0x1p+1021 (;=2.24712e+307;)
    f64.mul)
  ;; Function 795
  (func $fn_795 (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 40
      i32.sub
      i32.store
      global.get 2
      i32.load
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=8
      local.set 3
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 2
      i32.load offset=16
      local.set 5
      local.get 2
      i32.load offset=20
      local.set 6
      local.get 2
      i32.load offset=24
      local.set 7
      local.get 2
      i32.load offset=28
      local.set 10
      local.get 2
      i32.load offset=32
      local.set 8
      local.get 2
      i32.load offset=36
      local.set 9
      local.get 2
      i32.load offset=4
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
        local.set 11
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 2
        i32.shr_u
        local.tee 3
        i32.const 1
        i32.and
        local.set 10
        local.get 1
        i32.const 6
        i32.and
        local.set 7
      end
      block  ;; label = @2
        loop  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 6
              i32.const 4121
              i32.gt_s
              br_if 3 (;@2;)
              local.get 4
              local.set 5
              local.get 6
              i32.load8_u offset=71040
              local.tee 3
              i32.const 31
              i32.and
              local.set 8
              local.get 3
              i32.const 5
              i32.shr_u
              local.tee 4
              i32.const 7
              i32.ne
              local.set 2
              local.get 6
              i32.const 1
              i32.add
              local.set 3
              block  ;; label = @6
                local.get 2
                br_if 0 (;@6;)
                local.get 6
                i32.const 2
                i32.add
                local.set 3
                local.get 6
                i32.const 71041
                i32.add
                i32.load8_s
                local.tee 4
                i32.const 255
                i32.and
                local.set 2
                local.get 4
                i32.const 0
                i32.ge_s
                if  ;; label = @7
                  local.get 2
                  i32.const 7
                  i32.add
                  local.set 4
                  br 1 (;@6;)
                end
                local.get 3
                i32.load8_u offset=71040
                local.set 3
                local.get 4
                i32.const -65
                i32.le_u
                if  ;; label = @7
                  local.get 2
                  i32.const 8
                  i32.shl
                  local.get 3
                  i32.or
                  i32.const 32633
                  i32.sub
                  local.set 4
                  local.get 6
                  i32.const 3
                  i32.add
                  local.set 3
                  br 1 (;@6;)
                end
                local.get 6
                i32.const 71043
                i32.add
                i32.load8_u
                local.get 2
                i32.const 16
                i32.shl
                i32.or
                local.get 3
                i32.const 8
                i32.shl
                i32.or
                i32.const 12566393
                i32.sub
                local.set 4
                local.get 6
                i32.const 4
                i32.add
                local.set 3
              end
              local.get 3
              local.set 6
              local.get 4
              local.get 5
              i32.add
              i32.const 1
              i32.add
              local.set 4
              local.get 8
              i32.const 31
              i32.eq
              local.set 3
            end
            block  ;; label = @5
              local.get 3
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  i32.eqz
                  local.tee 3
                  br_if 4 (;@3;)
                  local.get 7
                  i32.const 6
                  i32.eq
                  local.tee 3
                  br_if 2 (;@5;)
                  local.get 5
                  local.get 10
                  i32.add
                  local.set 5
                end
                loop  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    local.get 5
                    i32.le_u
                    local.tee 3
                    br_if 5 (;@3;)
                    local.get 5
                    i32.const 1
                    i32.add
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  local.get 11
                  i32.eqz
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 5
                    local.get 3
                    call $fn_113
                    i32.const 0
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 3
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 5
                    i32.const 2
                    i32.add
                    local.set 5
                    local.get 3
                    i32.eqz
                    local.tee 3
                    br_if 1 (;@7;)
                  end
                end
                global.get 1
                i32.eqz
                br_if 2 (;@4;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                local.get 8
                i32.shr_u
                i32.const 1
                i32.and
                i32.eqz
                local.tee 3
                br_if 3 (;@3;)
              end
            end
            global.get 1
            i32.eqz
            local.get 11
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 5
              local.get 4
              call $fn_113
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.eqz
              local.tee 3
              br_if 2 (;@3;)
            end
          end
        end
        local.get 9
        i32.const -1
        global.get 1
        select
        local.set 9
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 9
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
    i32.store offset=4
    local.get 2
    local.get 3
    i32.store offset=8
    local.get 2
    local.get 4
    i32.store offset=12
    local.get 2
    local.get 5
    i32.store offset=16
    local.get 2
    local.get 6
    i32.store offset=20
    local.get 2
    local.get 7
    i32.store offset=24
    local.get 2
    local.get 10
    i32.store offset=28
    local.get 2
    local.get 8
    i32.store offset=32
    local.get 2
    local.get 9
    i32.store offset=36
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i32.const 0)
  ;; Function 796
  (func $fn_796 (type 9) (param i32)
    (local i32 i32 i32 i32 i32 i32)
    local.get 0
    i32.load
    local.set 5
    local.get 0
    i32.load offset=8
    local.set 2
    loop  ;; label = @1
      local.get 1
      i32.const 1
      i32.add
      local.tee 3
      local.get 5
      i32.ge_s
      i32.eqz
      if  ;; label = @2
        block  ;; label = @3
          local.get 2
          local.get 1
          i32.const 2
          i32.shl
          i32.add
          i32.load
          local.tee 6
          local.get 2
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load
          i32.eq
          if  ;; label = @4
            local.get 1
            local.set 3
            br 1 (;@3;)
          end
          loop  ;; label = @4
            local.get 5
            local.get 1
            local.tee 3
            i32.const 3
            i32.add
            i32.gt_s
            if  ;; label = @5
              local.get 2
              local.get 1
              i32.const 2
              i32.shl
              i32.add
              i32.load offset=4
              local.get 2
              local.get 1
              i32.const 2
              i32.add
              local.tee 1
              i32.const 2
              i32.shl
              i32.add
              i32.load
              i32.eq
              br_if 1 (;@4;)
            end
          end
          local.get 2
          local.get 4
          i32.const 2
          i32.shl
          i32.add
          local.tee 1
          local.get 6
          i32.store
          local.get 1
          local.get 2
          local.get 3
          i32.const 2
          i32.shl
          i32.add
          i32.load offset=4
          i32.store offset=4
          local.get 4
          i32.const 2
          i32.add
          local.set 4
        end
        local.get 3
        i32.const 2
        i32.add
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 0
    local.get 4
    i32.store)
  ;; Function 797
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_797 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32 i32 i32)
    local.get 2
    i32.load16_u align=1
    local.get 2
    i32.load8_u offset=2
    i32.const 16
    i32.shl
    i32.const 2031616
    i32.and
    i32.or
    local.get 1
    i32.gt_u
    if  ;; label = @1
      local.get 0
      i32.const 0
      i32.store
      i32.const 0
      return
    end
    i32.const -1
    local.set 5
    local.get 2
    local.get 3
    i32.const 1
    i32.sub
    local.tee 4
    i32.const 3
    i32.mul
    i32.add
    local.tee 3
    i32.load16_u align=1
    local.get 3
    i32.load8_u offset=2
    i32.const 16
    i32.shl
    i32.or
    local.get 1
    i32.gt_u
    if (result i32)  ;; label = @1
      i32.const 0
      local.set 3
      loop  ;; label = @2
        local.get 4
        local.get 3
        i32.sub
        i32.const 2
        i32.lt_s
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.add
          i32.const 2
          i32.div_s
          local.tee 5
          local.get 4
          local.get 1
          local.get 2
          local.get 5
          i32.const 3
          i32.mul
          i32.add
          local.tee 4
          i32.load16_u align=1
          local.get 4
          i32.load8_u offset=2
          i32.const 16
          i32.shl
          i32.const 2031616
          i32.and
          i32.or
          i32.lt_u
          local.tee 6
          select
          local.set 4
          local.get 3
          local.get 5
          local.get 6
          select
          local.set 3
          br 1 (;@2;)
        end
      end
      local.get 0
      local.get 2
      local.get 3
      i32.const 3
      i32.mul
      i32.add
      local.tee 0
      i32.load16_u align=1
      local.get 0
      i32.load8_u offset=2
      local.tee 0
      i32.const 16
      i32.shl
      i32.const 2031616
      i32.and
      i32.or
      i32.store
      local.get 3
      i32.const 5
      i32.shl
      local.get 0
      i32.const 5
      i32.shr_u
      i32.or
      i32.const 32
      i32.add
    else
      i32.const -1
    end)
  ;; Function 798
  (func $fn_798 (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    block  ;; label = @1
      local.get 3
      if  ;; label = @2
        local.get 4
        i32.const 4
        i32.add
        local.get 0
        i32.const 2
        local.get 1
        local.get 2
        call $fn_565
        i32.const 1
        i32.eq
        if  ;; label = @3
          local.get 4
          i32.load offset=4
          local.set 0
          br 2 (;@1;)
        end
        local.get 0
        i32.const 64262
        i32.eq
        if  ;; label = @3
          i32.const 64261
          local.set 0
          br 2 (;@1;)
        end
        local.get 0
        i32.const 8163
        i32.ne
        if  ;; label = @3
          local.get 0
          i32.const 8147
          i32.ne
          br_if 2 (;@1;)
          i32.const 912
          local.set 0
          br 2 (;@1;)
        end
        i32.const 944
        local.set 0
        br 1 (;@1;)
      end
      local.get 0
      i32.const 127
      i32.le_u
      if  ;; label = @2
        local.get 0
        i32.const 32
        i32.sub
        local.get 0
        local.get 0
        i32.const 97
        i32.sub
        i32.const 26
        i32.lt_u
        select
        local.set 0
        br 1 (;@1;)
      end
      local.get 4
      i32.const 4
      i32.add
      local.get 0
      i32.const 0
      local.get 1
      local.get 2
      call $fn_565
      local.set 1
      local.get 4
      i32.load offset=4
      local.tee 2
      local.get 0
      local.get 2
      i32.const 127
      i32.gt_u
      select
      local.get 0
      local.get 1
      i32.const 1
      i32.eq
      select
      local.set 0
    end
    local.get 4
    i32.const 16
    i32.add
    global.set 0
    local.get 0)
  ;; Function 799
  (func $fn_799 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const -64
      i32.add
      i32.store
      global.get 2
      i32.load
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 5
      local.get 4
      i32.load offset=20
      local.set 6
      local.get 4
      i32.load offset=24
      local.set 7
      local.get 4
      i32.load offset=28
      local.set 8
      local.get 4
      i32.load offset=32
      local.set 9
      local.get 4
      i32.load offset=36
      local.set 11
      local.get 4
      i32.load offset=40
      local.set 12
      local.get 4
      i32.load offset=44
      local.set 13
      local.get 4
      i32.load offset=48
      local.set 14
      local.get 4
      i32.load offset=52
      local.set 15
      local.get 4
      i32.load offset=56
      local.set 16
      local.get 4
      i32.load offset=60
      local.set 17
      local.get 4
      i32.load offset=4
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
        local.set 10
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 80
        i32.sub
        local.tee 8
        global.set 0
        i32.const -2
        local.set 7
      end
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
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            block  ;; label = @13
                              local.get 0
                              br_table 0 (;@13;) 8 (;@5;) 2 (;@11;) 3 (;@10;) 5 (;@8;) 4 (;@9;) 7 (;@6;) 11 (;@2;)
                            end
                            i32.const -1
                            local.set 7
                            i32.const 0
                            local.set 0
                          end
                          global.get 1
                          i32.eqz
                          local.get 10
                          i32.eqz
                          i32.or
                          if  ;; label = @12
                            local.get 2
                            i32.const 16
                            call $fn_258
                            i32.const 0
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 3
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 3
                            i32.const 0
                            i32.lt_s
                            local.tee 3
                            br_if 10 (;@2;)
                          end
                          loop  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              local.get 2
                              i32.load
                              i32.lt_s
                              local.set 3
                            end
                            local.get 3
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                i32.const 2
                                i32.shl
                                local.tee 6
                                local.get 2
                                i32.load offset=8
                                local.tee 5
                                i32.add
                                i32.load
                                local.set 3
                              end
                              loop  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 3
                                  local.get 5
                                  local.get 6
                                  i32.add
                                  i32.load offset=4
                                  i32.lt_u
                                  local.set 5
                                end
                                local.get 5
                                global.get 1
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 8
                                    local.get 3
                                    i32.store offset=16
                                    local.get 8
                                    i32.const 16
                                    i32.add
                                    local.set 5
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 10
                                  i32.const 1
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 1
                                    local.get 5
                                    call $fn_205
                                    i32.const 1
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 5
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 3
                                    local.get 2
                                    i32.load offset=8
                                    local.set 5
                                    br 2 (;@14;)
                                  end
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 0
                                i32.const 2
                                i32.add
                                local.set 0
                                br 2 (;@12;)
                              end
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 2
                            i32.const 0
                            i32.store
                            i32.const 0
                            local.set 0
                          end
                          global.get 1
                          i32.eqz
                          local.get 10
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 2
                            i32.const 17
                            call $fn_258
                            i32.const 2
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 3
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 3
                            i32.const 0
                            i32.lt_s
                            local.tee 3
                            br_if 10 (;@2;)
                          end
                          loop  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 2
                              i32.load
                              local.get 0
                              i32.le_s
                              br_if 10 (;@3;)
                              local.get 2
                              i32.load offset=8
                              local.tee 5
                              local.get 0
                              i32.const 2
                              i32.shl
                              local.tee 7
                              i32.add
                              i32.load
                              local.set 3
                            end
                            loop  ;; label = @13
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 3
                                local.get 5
                                local.get 7
                                i32.add
                                i32.load offset=4
                                i32.lt_u
                                local.set 6
                              end
                              local.get 6
                              global.get 1
                              i32.const 2
                              i32.eq
                              i32.or
                              if  ;; label = @14
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 8
                                  i32.const 65039
                                  i32.store offset=20
                                  local.get 8
                                  local.get 3
                                  i32.store offset=16
                                  local.get 8
                                  i32.const 16
                                  i32.add
                                  local.set 6
                                end
                                global.get 1
                                i32.eqz
                                local.get 10
                                i32.const 3
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  local.get 1
                                  i32.const 2
                                  local.get 6
                                  call $fn_205
                                  i32.const 3
                                  global.get 1
                                  i32.const 1
                                  i32.eq
                                  br_if 14 (;@1;)
                                  drop
                                  local.set 6
                                end
                                global.get 1
                                i32.eqz
                                if  ;; label = @15
                                  local.get 3
                                  i32.const 1
                                  i32.add
                                  local.set 3
                                  local.get 2
                                  i32.load offset=8
                                  local.set 5
                                  br 2 (;@13;)
                                end
                              end
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.const 2
                              i32.add
                              local.set 0
                              br 1 (;@12;)
                            end
                          end
                        end
                        local.get 7
                        i32.const 0
                        global.get 1
                        select
                        local.set 7
                        global.get 1
                        i32.eqz
                        local.get 10
                        i32.const 4
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 2
                          i32.const 51
                          call $fn_258
                          i32.const 4
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 0
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.const 0
                          i32.lt_s
                          local.tee 0
                          br_if 7 (;@4;)
                        end
                        loop  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 7
                            local.get 2
                            i32.load
                            i32.ge_s
                            br_if 9 (;@3;)
                            local.get 2
                            i32.load offset=8
                            local.tee 0
                            local.get 7
                            i32.const 2
                            i32.shl
                            local.tee 6
                            i32.add
                            local.tee 3
                            i32.load
                            local.set 5
                          end
                          loop  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              i32.const 0
                              local.set 3
                              local.get 0
                              local.get 6
                              i32.add
                              i32.load offset=4
                              local.get 5
                              i32.gt_u
                              local.set 0
                            end
                            local.get 0
                            global.get 1
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              loop  ;; label = @14
                                local.get 0
                                local.get 3
                                i32.const 5
                                i32.ne
                                global.get 1
                                select
                                local.tee 0
                                global.get 1
                                i32.const 2
                                i32.eq
                                i32.or
                                if  ;; label = @15
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 8
                                    local.get 5
                                    i32.store offset=16
                                    local.get 8
                                    local.get 3
                                    i32.const 127995
                                    i32.add
                                    i32.store offset=20
                                    local.get 8
                                    i32.const 16
                                    i32.add
                                    local.set 0
                                  end
                                  global.get 1
                                  i32.eqz
                                  local.get 10
                                  i32.const 5
                                  i32.eq
                                  i32.or
                                  if  ;; label = @16
                                    local.get 1
                                    i32.const 2
                                    local.get 0
                                    call $fn_205
                                    i32.const 5
                                    global.get 1
                                    i32.const 1
                                    i32.eq
                                    br_if 15 (;@1;)
                                    drop
                                    local.set 0
                                  end
                                  global.get 1
                                  i32.eqz
                                  if  ;; label = @16
                                    local.get 3
                                    i32.const 1
                                    i32.add
                                    local.set 3
                                    br 2 (;@14;)
                                  end
                                end
                              end
                              global.get 1
                              i32.eqz
                              if  ;; label = @14
                                local.get 5
                                i32.const 1
                                i32.add
                                local.set 5
                                local.get 2
                                i32.load offset=8
                                local.set 0
                                br 2 (;@12;)
                              end
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 7
                            i32.const 2
                            i32.add
                            local.set 7
                            br 1 (;@11;)
                          end
                        end
                      end
                      local.get 0
                      i32.const 0
                      global.get 1
                      select
                      local.set 0
                      global.get 1
                      i32.eqz
                      local.get 10
                      i32.const 6
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 2
                        i32.const 19
                        call $fn_258
                        i32.const 6
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 3
                        i32.const 0
                        i32.lt_s
                        local.tee 3
                        br_if 6 (;@4;)
                      end
                      loop  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 2
                          i32.load
                          local.get 0
                          i32.le_s
                          br_if 8 (;@3;)
                          local.get 2
                          i32.load offset=8
                          local.tee 5
                          local.get 0
                          i32.const 2
                          i32.shl
                          local.tee 7
                          i32.add
                          i32.load
                          local.set 3
                        end
                        loop  ;; label = @11
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 3
                            local.get 5
                            local.get 7
                            i32.add
                            i32.load offset=4
                            i32.lt_u
                            local.set 6
                          end
                          local.get 6
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 8
                              local.get 3
                              i32.const 26
                              i32.div_s
                              local.tee 6
                              i32.const 127462
                              i32.add
                              local.tee 5
                              i32.store offset=16
                              local.get 8
                              local.get 6
                              i32.const -26
                              i32.mul
                              local.get 3
                              i32.add
                              i32.const 127462
                              i32.add
                              i32.store offset=20
                              local.get 8
                              i32.const 16
                              i32.add
                              local.set 6
                            end
                            global.get 1
                            i32.eqz
                            local.get 10
                            i32.const 7
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 1
                              i32.const 2
                              local.get 6
                              call $fn_205
                              i32.const 7
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 6
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                              local.get 2
                              i32.load offset=8
                              local.set 5
                              br 2 (;@11;)
                            end
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.const 2
                          i32.add
                          local.set 0
                          br 1 (;@10;)
                        end
                      end
                    end
                    loop  ;; label = @9
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 11
                        i32.const 2391
                        i32.gt_u
                        br_if 7 (;@3;)
                        i32.const -1
                        local.set 0
                        local.get 11
                        i32.load8_u offset=80416
                        local.tee 14
                        i32.const 1
                        i32.sub
                        local.set 15
                        i32.const 0
                        local.set 2
                        i32.const 0
                        local.set 7
                        i32.const 0
                        local.set 9
                        i32.const 0
                        local.set 5
                        loop  ;; label = @11
                          local.get 5
                          local.get 14
                          i32.ne
                          if  ;; label = @12
                            local.get 11
                            i32.const 80417
                            i32.add
                            i32.load8_u
                            i32.const 8192
                            i32.const 122880
                            local.get 11
                            i32.load8_u offset=80418
                            local.tee 13
                            i32.const 8
                            i32.shl
                            i32.const 7936
                            i32.and
                            local.tee 3
                            i32.const 4096
                            i32.lt_u
                            select
                            i32.or
                            local.set 12
                            local.get 8
                            i32.const 16
                            i32.add
                            local.tee 16
                            local.get 2
                            i32.const 2
                            i32.shl
                            i32.add
                            local.get 3
                            local.get 12
                            i32.or
                            local.tee 12
                            i32.store
                            local.get 2
                            i32.const 1
                            i32.add
                            local.set 3
                            local.get 13
                            i32.const 5
                            i32.shr_u
                            i32.const 3
                            i32.and
                            local.tee 6
                            if  ;; label = @13
                              local.get 9
                              i32.const 2
                              i32.ge_s
                              local.tee 7
                              br_if 6 (;@7;)
                              local.get 16
                              local.get 3
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.const 0
                              i32.store
                              local.get 8
                              i32.const 8
                              i32.add
                              local.get 9
                              i32.const 2
                              i32.shl
                              i32.add
                              local.get 3
                              i32.store
                              local.get 9
                              i32.const 1
                              i32.add
                              local.set 9
                              local.get 6
                              local.set 7
                              local.get 2
                              i32.const 2
                              i32.add
                              local.set 3
                            end
                            local.get 13
                            i32.extend8_s
                            i32.const 0
                            i32.lt_s
                            if  ;; label = @13
                              local.get 8
                              i32.const 16
                              i32.add
                              local.get 3
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.const 65039
                              i32.store
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                            end
                            local.get 5
                            local.get 15
                            i32.lt_s
                            if  ;; label = @13
                              local.get 8
                              i32.const 16
                              i32.add
                              local.get 3
                              i32.const 2
                              i32.shl
                              i32.add
                              i32.const 8205
                              i32.store
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                            end
                            local.get 2
                            local.get 0
                            local.get 12
                            i32.const 129456
                            i32.eq
                            select
                            local.set 0
                            local.get 11
                            i32.const 2
                            i32.add
                            local.set 11
                            local.get 5
                            i32.const 1
                            i32.add
                            local.set 5
                            local.get 3
                            local.set 2
                            br 1 (;@11;)
                          end
                        end
                        local.get 11
                        i32.const 1
                        i32.add
                        local.set 11
                        i32.const 4
                        i32.const 1
                        local.get 0
                        i32.const 0
                        i32.ge_s
                        select
                        local.set 13
                        local.get 8
                        i32.const 16
                        i32.add
                        local.tee 3
                        local.get 8
                        i32.load offset=12
                        i32.const 2
                        i32.shl
                        i32.add
                        local.set 14
                        local.get 8
                        i32.load offset=8
                        i32.const 2
                        i32.shl
                        local.get 3
                        i32.add
                        local.set 5
                        local.get 0
                        i32.const 2
                        i32.shl
                        local.get 3
                        i32.add
                        local.set 15
                        local.get 7
                        i32.const 2
                        i32.shl
                        local.tee 3
                        i32.load offset=82836
                        local.set 12
                        local.get 7
                        i32.const 3
                        i32.eq
                        local.set 16
                        i32.const 0
                        local.set 6
                      end
                      loop  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          local.get 13
                          i32.eq
                          local.tee 3
                          br_if 2 (;@9;)
                          local.get 6
                          i32.const 129456
                          i32.add
                          local.set 17
                          i32.const 0
                          local.set 3
                        end
                        loop  ;; label = @11
                          local.get 9
                          local.get 3
                          local.get 12
                          i32.ne
                          global.get 1
                          select
                          local.tee 9
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.const 0
                              i32.ge_s
                              if  ;; label = @14
                                local.get 15
                                local.get 17
                                i32.store
                              end
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 7
                                    i32.const 1
                                    i32.sub
                                    br_table 0 (;@16;) 1 (;@15;) 1 (;@15;) 2 (;@14;)
                                  end
                                  local.get 5
                                  local.get 3
                                  i32.const 127995
                                  i32.add
                                  i32.store
                                  br 1 (;@14;)
                                end
                                local.get 3
                                i32.const 5
                                i32.div_u
                                local.tee 9
                                i32.const -5
                                i32.mul
                                local.get 3
                                i32.add
                                local.set 4
                                local.get 5
                                local.get 4
                                local.get 9
                                i32.le_u
                                local.get 16
                                i32.and
                                local.get 9
                                i32.add
                                i32.const 127995
                                i32.add
                                i32.store
                                local.get 14
                                local.get 4
                                i32.const 127995
                                i32.add
                                i32.store
                              end
                              local.get 8
                              i32.const 16
                              i32.add
                              local.set 9
                            end
                            global.get 1
                            i32.eqz
                            local.get 10
                            i32.const 8
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 1
                              local.get 2
                              local.get 9
                              call $fn_205
                              i32.const 8
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 9
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 3
                              i32.const 1
                              i32.add
                              local.set 3
                              br 2 (;@11;)
                            end
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 6
                          i32.const 1
                          i32.add
                          local.set 6
                          br 1 (;@10;)
                        end
                      end
                    end
                  end
                  loop  ;; label = @8
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.const 17
                      i32.gt_u
                      br_if 6 (;@3;)
                      local.get 8
                      i32.const 127988
                      i32.store offset=16
                      i32.const 1
                      local.set 5
                      loop  ;; label = @10
                        local.get 3
                        i32.const 1
                        i32.add
                        local.set 0
                        i32.const 1
                        local.get 3
                        i32.shl
                        i32.const 133152
                        i32.and
                        i32.eqz
                        if  ;; label = @11
                          local.get 5
                          i32.const 2
                          i32.shl
                          local.tee 7
                          local.get 8
                          i32.const 16
                          i32.add
                          i32.add
                          local.get 3
                          i32.load8_u offset=82816
                          i32.const 917504
                          i32.or
                          i32.store
                          local.get 5
                          i32.const 1
                          i32.add
                          local.set 5
                          local.get 0
                          local.set 3
                          br 1 (;@10;)
                        end
                      end
                      local.get 8
                      i32.const 16
                      i32.add
                      local.tee 2
                      local.get 5
                      i32.const 2
                      i32.shl
                      i32.add
                      i32.const 917631
                      i32.store
                      local.get 5
                      i32.const 1
                      i32.add
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 10
                    i32.const 9
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 1
                      local.get 3
                      local.get 2
                      call $fn_205
                      i32.const 9
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 2
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 0
                      local.set 3
                      br 1 (;@8;)
                    end
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  i32.const 21783
                  i32.const 18591
                  i32.const 2004
                  i32.const 21852
                  call $host_b
                  unreachable
                end
              end
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  i32.const 6
                  i32.eq
                  local.tee 0
                  br_if 4 (;@3;)
                end
                global.get 1
                i32.eqz
                local.get 10
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 5
                  local.get 1
                  local.get 2
                  call $fn_799
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 7
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 7
                  i32.const 0
                  i32.lt_s
                  local.tee 0
                  br_if 5 (;@2;)
                  local.get 2
                  i32.const 0
                  i32.store
                  local.get 5
                  i32.const 1
                  i32.add
                  local.set 5
                  br 1 (;@6;)
                end
              end
            end
            local.get 0
            i32.const 0
            global.get 1
            select
            local.set 0
            global.get 1
            i32.eqz
            local.get 10
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              i32.const 20
              call $fn_258
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 3
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 0
              i32.lt_s
              local.tee 3
              br_if 1 (;@4;)
            end
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                i32.load
                local.get 0
                i32.le_s
                br_if 3 (;@3;)
                local.get 2
                i32.load offset=8
                local.tee 5
                local.get 0
                i32.const 2
                i32.shl
                local.tee 7
                i32.add
                i32.load
                local.set 3
              end
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 3
                  local.get 5
                  local.get 7
                  i32.add
                  i32.load offset=4
                  i32.lt_u
                  local.set 6
                end
                local.get 6
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i64.const 36159329730063
                    i64.store offset=20 align=4
                    local.get 8
                    local.get 3
                    i32.store offset=16
                    local.get 8
                    i32.const 16
                    i32.add
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  local.get 10
                  i32.const 12
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 1
                    i32.const 3
                    local.get 6
                    call $fn_205
                    i32.const 12
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 6
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    local.get 2
                    i32.load offset=8
                    local.set 5
                    br 2 (;@6;)
                  end
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                i32.const 2
                i32.add
                local.set 0
                br 1 (;@5;)
              end
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            i32.const -1
            local.set 7
            br 2 (;@2;)
          end
        end
        local.get 7
        i32.const 0
        global.get 1
        select
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 8
        i32.const 80
        i32.add
        global.set 0
        local.get 7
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 3
    i32.store offset=12
    local.get 4
    local.get 5
    i32.store offset=16
    local.get 4
    local.get 6
    i32.store offset=20
    local.get 4
    local.get 7
    i32.store offset=24
    local.get 4
    local.get 8
    i32.store offset=28
    local.get 4
    local.get 9
    i32.store offset=32
    local.get 4
    local.get 11
    i32.store offset=36
    local.get 4
    local.get 12
    i32.store offset=40
    local.get 4
    local.get 13
    i32.store offset=44
    local.get 4
    local.get 14
    i32.store offset=48
    local.get 4
    local.get 15
    i32.store offset=52
    local.get 4
    local.get 16
    i32.store offset=56
    local.get 4
    local.get 17
    i32.store offset=60
    global.get 2
    global.get 2
    i32.load
    i32.const -64
    i32.sub
    i32.store
    i32.const 0)
