  ;; Function 836
  (func $fn_836 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32)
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
      i32.load offset=8
      local.set 2
      local.get 3
      i32.load offset=12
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
      block  ;; label = @2
        global.get 1
        i32.const 1
        global.get 1
        if (result i32)  ;; label = @3
          local.get 4
        else
          local.get 0
          i32.load offset=8
          local.get 2
          i32.add
          local.tee 4
          local.get 0
          i32.load offset=12
          i32.le_s
        end
        select
        i32.eqz
        br_if 0 (;@2;)
        global.get 1
        i32.eqz
        local.get 5
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
          local.get 1
          call $fn_326
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.eqz
          local.tee 4
          br_if 1 (;@2;)
          i32.const -1
          return
        end
      end
      loop  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.const 0
          i32.le_s
          local.tee 4
          if  ;; label = @4
            i32.const 0
            return
          end
          local.get 2
          i32.const 1
          i32.sub
          local.set 2
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          call $fn_133
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          i32.eqz
          local.tee 4
          br_if 1 (;@2;)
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
    i32.store offset=4
    local.get 3
    local.get 2
    i32.store offset=8
    local.get 3
    local.get 4
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
  ;; Function 837
  (func $fn_837 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32)
    local.get 1
    i32.load offset=4
    local.tee 5
    i32.const 2147483647
    i32.and
    local.tee 3
    i32.eqz
    if  ;; label = @1
      local.get 2
      return
    end
    local.get 0
    i32.load offset=4
    i32.const 2147483647
    i32.and
    block (result i32)  ;; label = @1
      local.get 5
      i32.const 0
      i32.lt_s
      if  ;; label = @2
        local.get 1
        i32.load16_u offset=16
        br 1 (;@1;)
      end
      local.get 1
      i32.load8_u offset=16
    end
    local.set 5
    local.get 3
    i32.const 1
    i32.sub
    local.set 6
    local.get 3
    i32.sub
    local.set 4
    block  ;; label = @1
      loop  ;; label = @2
        local.get 2
        local.get 4
        i32.gt_s
        br_if 1 (;@1;)
        local.get 0
        local.get 5
        local.get 2
        call $fn_110
        local.tee 3
        i32.const 0
        i32.lt_s
        local.get 3
        local.get 4
        i32.gt_s
        i32.or
        br_if 1 (;@1;)
        local.get 0
        local.get 1
        local.get 3
        i32.const 1
        i32.add
        local.tee 2
        i32.const 1
        local.get 6
        call $fn_585
        br_if 0 (;@2;)
      end
      local.get 3
      return
    end
    i32.const -1)
  ;; Function 838
  (func $fn_838 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32 i32 i32 i64 i64)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=12
      local.set 3
      local.get 2
      i32.load offset=16
      local.set 4
      local.get 2
      i32.load offset=20
      local.set 6
      local.get 2
      i64.load offset=24 align=4
      local.set 8
      local.get 2
      i32.load offset=32
      local.set 7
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
        call $fn_470
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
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
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 3
            i32.eqz
            local.tee 3
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            i32.const 113
            local.get 1
            i32.const 0
            call $fn_25
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 8
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            i64.const -4294967296
            i64.and
            local.tee 1
            i64.const 8589934592
            i64.eq
            local.get 1
            i64.const 12884901888
            i64.eq
            local.tee 4
            i32.or
            local.set 3
          end
          i32.const 6605
          local.get 3
          i32.const 0
          local.get 7
          local.get 3
          global.get 1
          select
          local.tee 7
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          global.get 1
          select
          select
          local.set 3
          local.get 7
          i32.eqz
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i64.const 25769803776
              i64.eq
              local.tee 3
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              call $fn_65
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
              i64.eq
              br_if 2 (;@3;)
              i32.const 0
              local.set 4
              local.get 1
              i32.wrap_i64
              i32.const 103
              i32.const 0
              call $fn_110
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 3
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            if (result i32)  ;; label = @5
              local.get 3
            else
              local.get 3
              i32.const 0
              i32.ge_s
              br_if 3 (;@2;)
              i32.const 13578
            end
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            i32.const 0
            call $fn_23
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
        end
        local.get 4
        i32.const -1
        global.get 1
        select
        local.set 4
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
    local.get 3
    i32.store offset=12
    local.get 2
    local.get 4
    i32.store offset=16
    local.get 2
    local.get 6
    i32.store offset=20
    local.get 2
    local.get 8
    i64.store offset=24 align=4
    local.get 2
    local.get 7
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i32.const 0)
  ;; Function 839
  (func $fn_839 (type 9) (param i32)
    (local i64 i32 i32 i32 i32 i32)
    local.get 0
    i32.load offset=8
    local.tee 3
    i32.const 0
    local.get 3
    i32.const 0
    i32.gt_s
    select
    local.set 5
    local.get 0
    i32.const 16
    i32.add
    local.set 4
    loop  ;; label = @1
      local.get 2
      local.get 5
      i32.eq
      i32.eqz
      if  ;; label = @2
        local.get 4
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 6
        local.get 6
        i64.load
        local.get 1
        i64.add
        local.tee 1
        i64.const 72057594037927935
        i64.and
        i64.store
        local.get 2
        i32.const 1
        i32.add
        local.set 2
        local.get 1
        i64.const 56
        i64.shr_s
        local.set 1
        br 1 (;@1;)
      end
    end
    local.get 1
    i64.eqz
    local.get 3
    i32.const 38
    i32.gt_s
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 0
      local.get 3
      i32.const 1
      i32.add
      i32.store offset=8
      local.get 4
      local.get 3
      i32.const 3
      i32.shl
      i32.add
      local.get 1
      i64.store
    end)
  ;; Function 840
  ;; Initial table slot: 270
  (func $fn_840 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i64 i64 i64)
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
      i64.load offset=32 align=4
      local.set 8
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
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 2
        global.set 0
        local.get 3
        i64.load
        local.set 8
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 4
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 4
              local.get 8
              i64.const -4294967297
              i64.le_u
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
                local.get 6
                i32.eqz
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_38
                  i32.const 0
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
                local.get 8
                i32.wrap_i64
                local.tee 4
                i32.load
                i32.const 1
                i32.add
                local.set 5
                local.get 4
                local.get 5
                i32.store
                br 2 (;@4;)
              end
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 8
              call $fn_39
              i32.const 1
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 8
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 8
              local.tee 1
              i64.const -4294967296
              i64.and
              local.tee 7
              i64.const 25769803776
              i64.eq
              local.tee 4
              br_if 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 3
            i64.load offset=8
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 1
            call $fn_50
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 3
          end
          local.get 4
          local.get 3
          i32.eqz
          global.get 1
          select
          local.set 4
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              br_if 1 (;@4;)
              local.get 8
              i64.const -4294967296
              i64.lt_u
              local.set 4
              i64.const 12884901888
              local.set 1
            end
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  br_if 1 (;@6;)
                  local.get 8
                  i32.wrap_i64
                  local.set 4
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  local.get 4
                  local.get 3
                  call $fn_75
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
                  local.get 4
                  i32.const 0
                  i32.lt_s
                  br_if 3 (;@4;)
                  local.get 4
                  i32.eqz
                  local.tee 4
                  br_if 1 (;@6;)
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 4
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  call $fn_104
                  i32.const 4
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 1
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 1
                  i64.const 25769803776
                  i64.eq
                  br_if 2 (;@5;)
                  local.get 2
                  i32.load8_u
                  i32.const 16
                  i32.and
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
                      i64.load offset=16
                      local.tee 7
                      i64.const -38654705664
                      i64.ge_u
                      local.tee 4
                      if  ;; label = @10
                        local.get 7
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
                    i32.const 5
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      i32.const 69
                      local.get 7
                      i32.const 16391
                      call $fn_31
                      i32.const 5
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 4
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      i32.const 0
                      i32.lt_s
                      br_if 4 (;@5;)
                      local.get 2
                      i64.load offset=24
                      local.tee 7
                      i64.const -38654705664
                      i64.ge_u
                      local.tee 4
                      if  ;; label = @10
                        local.get 7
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
                    i32.const 6
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 1
                      i32.const 70
                      local.get 7
                      i32.const 16391
                      call $fn_31
                      i32.const 6
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 4
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 4
                      i32.const 0
                      i32.ge_s
                      local.tee 4
                      br_if 2 (;@7;)
                      br 4 (;@5;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i64.load offset=8
                    local.tee 7
                    i64.const -38654705664
                    i64.ge_u
                    local.tee 4
                    if  ;; label = @9
                      local.get 7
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
                  i32.const 7
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.const 68
                    local.get 7
                    i32.const 16391
                    call $fn_31
                    i32.const 7
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 4
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    i32.const 0
                    i32.lt_s
                    local.tee 4
                    br_if 3 (;@5;)
                    local.get 2
                    i64.load32_u
                    i64.const 1
                    i64.shr_u
                    i64.const 1
                    i64.and
                    i64.const 4294967296
                    i64.or
                    local.set 7
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 1
                    i32.const 66
                    local.get 7
                    i32.const 16391
                    call $fn_31
                    i32.const 8
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                    local.set 4
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    i32.const 0
                    i32.lt_s
                    local.tee 4
                    br_if 3 (;@5;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  i64.load32_u
                  i64.const 2
                  i64.shr_u
                  i64.const 1
                  i64.and
                  i64.const 4294967296
                  i64.or
                  local.set 7
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 67
                  local.get 7
                  i32.const 16391
                  call $fn_31
                  i32.const 9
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
                  local.get 4
                  i32.const 0
                  i32.lt_s
                  local.tee 4
                  br_if 2 (;@5;)
                  local.get 2
                  i64.load32_u
                  i64.const 1
                  i64.and
                  i64.const 4294967296
                  i64.or
                  local.set 7
                end
                global.get 1
                i32.eqz
                local.get 6
                i32.const 10
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 1
                  i32.const 65
                  local.get 7
                  i32.const 16391
                  call $fn_31
                  i32.const 10
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 4
                end
                global.get 1
                i32.eqz
                local.get 4
                i32.const 0
                i32.lt_s
                i32.and
                br_if 1 (;@5;)
                global.get 1
                i32.eqz
                local.get 6
                i32.const 11
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 2
                  call $fn_79
                  i32.const 11
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 12
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 3
                call $fn_26
                i32.const 12
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 13
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 8
                call $fn_20
                i32.const 13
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
            local.get 6
            i32.const 14
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              call $fn_79
              i32.const 14
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            global.get 1
            i32.eqz
            local.get 6
            i32.const 15
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 1
              call $fn_20
              i32.const 15
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 16
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            call $fn_26
            i32.const 16
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.const 17
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 8
            call $fn_20
            i32.const 17
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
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
      if  ;; label = @2
        local.get 2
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
    local.get 7
    i64.store offset=24 align=4
    local.get 5
    local.get 8
    i64.store offset=32 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 40
    i32.add
    i32.store
    i64.const 0)
  ;; Function 841
  (func $fn_841 (type 38) (param i32 i64 i32 i64 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 52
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
      local.set 4
      local.get 5
      i32.load offset=28
      local.set 6
      local.get 5
      i32.load offset=32
      local.set 7
      local.get 5
      i64.load offset=36 align=4
      local.set 9
      local.get 5
      i64.load offset=44 align=4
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 32
        i32.sub
        local.tee 6
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 6
        local.get 3
        call $fn_628
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      local.get 7
      local.get 7
      i32.const 0
      i32.lt_s
      global.get 1
      select
      local.set 7
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          if  ;; label = @4
            i32.const -1
            local.set 4
            br 2 (;@2;)
          end
          local.get 6
          i64.load offset=16
          local.set 9
          local.get 6
          i64.load offset=24
          local.set 10
          local.get 6
          i32.load
          local.get 4
          i32.or
          local.set 4
          local.get 6
          i64.load offset=8
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 3
          local.get 9
          local.get 10
          local.get 4
          call $fn_121
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 8
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 6
          call $fn_79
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
        local.get 6
        i32.const 32
        i32.add
        global.set 0
        local.get 4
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
    local.get 4
    i32.store offset=24
    local.get 5
    local.get 6
    i32.store offset=28
    local.get 5
    local.get 7
    i32.store offset=32
    local.get 5
    local.get 9
    i64.store offset=36 align=4
    local.get 5
    local.get 10
    i64.store offset=44 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i32.const 0)
  ;; Function 842
  (func $fn_842 (type 11) (param i32 i64) (result i32)
    (local i32 i32 i32 i32 i32)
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
      local.tee 2
      i32.load
      local.set 0
      local.get 2
      i32.load offset=12
      local.set 4
      local.get 2
      i32.load offset=16
      local.set 3
      local.get 2
      i32.load offset=20
      local.set 5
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
        local.set 6
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 5
        global.set 0
        i32.const -1
        local.set 4
        local.get 5
        i32.const 12
        i32.add
        local.set 3
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 3
        local.get 1
        call $fn_193
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 3
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          br_if 1 (;@2;)
          local.get 5
          i32.load offset=12
          local.tee 4
          i32.const 37
          i32.sub
          i32.const -36
          i32.gt_u
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 21474
          i32.const 0
          call $fn_51
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 4
        i32.const -1
        global.get 1
        select
        local.set 4
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.const 16
        i32.add
        global.set 0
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
    i32.store offset=12
    local.get 2
    local.get 3
    i32.store offset=16
    local.get 2
    local.get 5
    i32.store offset=20
    global.get 2
    global.get 2
    i32.load
    i32.const 24
    i32.add
    i32.store
    i32.const 0)
  ;; Function 843
  (func $fn_843 (type 7) (param i32 i64) (result i64)
    (local i32 i32 i32 i64)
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
      local.tee 4
      i32.load
      local.set 0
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i64.const 32
        i64.shr_u
        local.tee 5
        i64.const 7
        i64.ne
        local.get 5
        i32.wrap_i64
        i32.const -9
        i32.ne
        i32.and
        i32.eqz
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            if  ;; label = @5
              local.get 1
              i64.const -38654705664
              i64.lt_u
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
            block  ;; label = @5
              local.get 1
              i64.const -4294967296
              i64.lt_u
              br_if 0 (;@5;)
              local.get 1
              i32.wrap_i64
              local.tee 2
              i32.load16_u offset=6
              i32.const 34
              i32.ne
              br_if 0 (;@5;)
              local.get 2
              i64.load offset=32
              local.tee 1
              i64.const 32
              i64.shr_u
              local.tee 5
              i64.const 7
              i64.ne
              local.get 5
              i32.wrap_i64
              i32.const -9
              i32.ne
              i32.and
              br_if 0 (;@5;)
              local.get 1
              i64.const -38654705664
              i64.lt_u
              br_if 2 (;@3;)
              br 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 3
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 6082
            i32.const 0
            call $fn_23
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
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
        if  ;; label = @3
          local.get 1
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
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
  ;; Function 844
  (func $fn_844 (type 6) (param i32 i32 i32)
    (local i32)
    local.get 1
    i32.load
    local.set 3
    loop  ;; label = @1
      local.get 2
      local.get 0
      local.get 3
      i32.add
      i32.load8_u
      call $via_QTS_RuntimeDumpMemoryUsage_444
      i32.eqz
      if  ;; label = @2
        local.get 1
        local.get 3
        i32.const 1
        i32.add
        local.tee 3
        i32.store
        br 1 (;@1;)
      end
    end)
  ;; Function 845
  (func $fn_845 (type 6) (param i32 i32 i32)
    (local i32 i32 i32 i32 i32 i32 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i32.load
      local.tee 4
      i32.add
      i32.load8_u
      i32.const 253
      i32.and
      i32.const 44
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.const 10
      i32.add
      local.set 8
      i32.const 100
      local.set 5
      local.get 4
      i32.const 1
      i32.add
      local.tee 9
      local.set 3
      block  ;; label = @2
        loop  ;; label = @3
          local.get 0
          local.get 3
          i32.add
          i32.load8_u
          i32.const 48
          i32.sub
          local.tee 7
          i32.const 255
          i32.and
          i32.const 9
          i32.gt_u
          br_if 1 (;@2;)
          local.get 5
          local.get 7
          i32.mul
          local.get 6
          i32.add
          local.set 6
          local.get 3
          local.get 4
          i32.sub
          local.get 5
          i32.const 10
          i32.div_s
          local.set 5
          local.get 3
          i32.const 1
          i32.add
          local.set 3
          i32.const 9
          i32.ne
          br_if 0 (;@3;)
        end
        local.get 8
        local.set 3
      end
      local.get 3
      local.get 9
      i32.le_s
      br_if 0 (;@1;)
      local.get 2
      local.get 6
      i32.store
      local.get 1
      local.get 3
      i32.store
    end)
  ;; Function 846
  (func $fn_846 (type 45) (param i64) (result i64)
    local.get 0
    i64.const 400
    i64.rem_s
    i64.eqz
    i64.extend_i32_u
    i64.const 366
    i64.const 365
    local.get 0
    i64.const 3
    i64.and
    i64.eqz
    select
    local.get 0
    i64.const 100
    i64.rem_s
    i64.eqz
    i64.extend_i32_u
    i64.sub
    i64.add)
  ;; Function 847
  (func $fn_847 (type 45) (param i64) (result i64)
    (local i64)
    local.get 0
    i64.const 365
    i64.mul
    local.get 0
    i64.const 1969
    i64.sub
    i64.const 2
    i64.shr_s
    i64.add
    local.get 0
    i64.const 1901
    i64.sub
    local.tee 1
    local.get 1
    i64.const 100
    i64.rem_s
    local.tee 1
    i64.sub
    local.get 1
    i64.const 63
    i64.shr_s
    i64.const -100
    i64.and
    i64.add
    i64.const -100
    i64.div_s
    i64.add
    local.get 0
    i64.const 1601
    i64.sub
    local.tee 0
    local.get 0
    i64.const 400
    i64.rem_s
    local.tee 0
    i64.sub
    local.get 0
    i64.const 63
    i64.shr_s
    i64.const -400
    i64.and
    i64.add
    i64.const 400
    i64.div_s
    i64.add
    i64.const 719050
    i64.sub)
  ;; Function 848
  ;; Initial table slot: 230
  (func $fn_848 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 f64 f64)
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
      local.set 7
      local.get 5
      i32.load offset=32
      local.set 8
      local.get 5
      i32.load offset=36
      local.set 9
      local.get 5
      i32.load offset=40
      local.set 10
      local.get 5
      i64.load offset=44 align=4
      local.set 16
      local.get 5
      i64.load offset=52 align=4
      local.set 17
      local.get 5
      f64.load offset=60 align=4
      local.set 19
      local.get 5
      i32.load offset=68
      local.set 11
      local.get 5
      i32.load offset=72
      local.set 14
      local.get 5
      i32.load offset=76
      local.set 12
      local.get 5
      i32.load offset=80
      local.set 15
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
        local.set 13
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 96
        i32.sub
        local.tee 9
        global.set 0
        i64.const 25769803776
        local.set 16
        local.get 9
        i32.const 16
        i32.add
        local.set 10
        local.get 4
        i32.const 15
        i32.and
        local.set 11
        local.get 4
        i32.const 8
        i32.shr_u
        i32.const 15
        i32.and
        local.tee 7
        i32.eqz
        local.set 8
      end
      global.get 1
      i32.eqz
      local.get 13
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 10
        local.get 11
        local.get 8
        call $fn_591
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      local.get 6
      local.get 8
      i32.const 0
      i32.lt_s
      global.get 1
      select
      local.set 6
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 6
          br_if 1 (;@2;)
          local.get 4
          i32.const 4
          i32.shr_u
          i32.const 15
          i32.and
          local.get 7
          i32.sub
          local.tee 4
          local.get 2
          i32.gt_s
          local.set 6
          local.get 2
          local.get 4
          local.get 6
          select
          local.tee 4
          i32.const 0
          i32.gt_s
          local.set 6
          local.get 4
          i32.const 0
          local.get 6
          select
          local.set 14
          local.get 10
          local.get 7
          i32.const 3
          i32.shl
          i32.add
          local.set 10
          local.get 8
          local.set 7
          i32.const 0
          local.set 4
        end
        loop  ;; label = @3
          local.get 6
          local.get 4
          local.get 14
          i32.ne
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
              local.get 4
              i32.const 3
              i32.shl
              local.tee 15
              local.get 3
              i32.add
              local.tee 6
              i64.load
              local.set 17
              local.get 9
              i32.const 8
              i32.add
              local.set 12
            end
            global.get 1
            i32.eqz
            local.get 13
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 12
              local.get 17
              call $fn_73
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
              br_if 3 (;@2;)
              local.get 10
              local.get 15
              i32.add
              local.get 9
              f64.load offset=8
              local.tee 20
              f64.trunc
              local.tee 19
              f64.store
              local.get 7
              i32.const 0
              local.get 20
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              local.tee 17
              i64.const 9218868437227405312
              i64.lt_u
              local.tee 6
              select
              local.set 7
              local.get 4
              i32.const 1
              i32.add
              local.set 4
              br 2 (;@3;)
            end
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          i32.eqz
          if  ;; label = @4
            i64.const -42949672960
            local.set 16
            br 2 (;@2;)
          end
          local.get 7
          i32.eqz
          local.get 2
          i32.const 0
          i32.le_s
          i32.or
          if (result f64)  ;; label = @4
            f64.const nan (;=nan;)
          else
            local.get 9
            i32.const 16
            i32.add
            local.get 11
            call $fn_589
          end
          local.set 19
        end
        global.get 1
        i32.eqz
        local.get 13
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 19
          call $fn_849
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 16
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 9
        i32.const 96
        i32.add
        global.set 0
        local.get 16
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
    local.get 7
    i32.store offset=28
    local.get 5
    local.get 8
    i32.store offset=32
    local.get 5
    local.get 9
    i32.store offset=36
    local.get 5
    local.get 10
    i32.store offset=40
    local.get 5
    local.get 16
    i64.store offset=44 align=4
    local.get 5
    local.get 17
    i64.store offset=52 align=4
    local.get 5
    local.get 19
    f64.store offset=60 align=4
    local.get 5
    local.get 11
    i32.store offset=68
    local.get 5
    local.get 14
    i32.store offset=72
    local.get 5
    local.get 12
    i32.store offset=76
    local.get 5
    local.get 15
    i32.store offset=80
    global.get 2
    global.get 2
    i32.load
    i32.const 84
    i32.add
    i32.store
    i64.const 0)
  ;; Function 849
  (func $fn_849 (type 101) (param i32 i64 f64) (result i64)
    (local i32 i32 i32 i64)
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
      f64.load offset=12 align=4
      local.set 2
      local.get 3
      i32.load offset=20
      local.set 4
      local.get 3
      i64.load offset=24 align=4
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
      local.get 4
      local.get 1
      i64.const -4294967296
      i64.lt_u
      global.get 1
      select
      local.set 4
      block  ;; label = @2
        block  ;; label = @3
          block (result i64)  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  br_if 1 (;@6;)
                  local.get 1
                  i32.wrap_i64
                  local.tee 4
                  i32.load16_u offset=6
                  i32.const 10
                  i32.ne
                  br_if 1 (;@6;)
                  local.get 4
                  i64.load offset=32
                  local.set 1
                end
                global.get 1
                i32.eqz
                local.get 5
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
                if  ;; label = @7
                  local.get 2
                  f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                  f64.le
                  local.get 2
                  f64.const -0x1p+31 (;=-2.14748e+09;)
                  f64.ge
                  i32.and
                  i32.eqz
                  if  ;; label = @8
                    local.get 2
                    i64.reinterpret_f64
                    local.set 6
                    br 3 (;@5;)
                  end
                  local.get 2
                  i32.trunc_sat_f64_s
                  local.tee 0
                  f64.convert_i32_s
                  i64.reinterpret_f64
                  local.tee 1
                  local.get 2
                  i64.reinterpret_f64
                  local.tee 6
                  i64.ne
                  br_if 2 (;@5;)
                  local.get 0
                  i64.extend_i32_u
                  br 3 (;@4;)
                end
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.const 1
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                i32.const 6788
                i32.const 0
                call $fn_23
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                i64.const 25769803776
                local.set 1
                br 4 (;@2;)
              end
            end
            global.get 1
            if (result i64)  ;; label = @5
              local.get 1
            else
              local.get 2
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              local.tee 1
              i64.const 9218868437227405313
              i64.lt_u
              br_if 2 (;@3;)
              i64.const -42949672960
            end
          end
          local.set 1
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            local.get 1
            i64.store offset=32
            local.get 1
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          local.get 6
          i64.const 9221120279990763520
          i64.sub
          local.tee 1
          i64.store offset=32
          local.get 1
          i64.const -38654705664
          i64.lt_u
          br_if 1 (;@2;)
          local.get 6
          i32.wrap_i64
          local.tee 0
          i32.load
          i32.const 1
          i32.add
          local.set 4
          local.get 0
          local.get 4
          i32.store
          local.get 1
          return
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
    f64.store offset=12 align=4
    local.get 3
    local.get 4
    i32.store offset=20
    local.get 3
    local.get 6
    i64.store offset=24 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 850
  ;; Initial table slot: 225
  (func $fn_850 (type 5) (param i32 i64 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 f64 f64 f64 f64 f64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 96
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
      local.set 7
      local.get 5
      i32.load offset=32
      local.set 9
      local.get 5
      i32.load offset=36
      local.set 10
      local.get 5
      i64.load offset=40 align=4
      local.set 13
      local.get 5
      i32.load offset=48
      local.set 11
      local.get 5
      i32.load offset=52
      local.set 12
      local.get 5
      f64.load offset=56 align=4
      local.set 15
      local.get 5
      f64.load offset=64 align=4
      local.set 16
      local.get 5
      f64.load offset=72 align=4
      local.set 17
      local.get 5
      f64.load offset=80 align=4
      local.set 18
      local.get 5
      f64.load offset=88 align=4
      local.set 19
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 336
        i32.sub
        local.tee 2
        global.set 0
        i64.const 25769803776
        local.set 13
        local.get 4
        i32.const 4
        i32.shr_u
        local.tee 3
        i32.const 1
        i32.and
        local.set 7
        local.get 2
        i32.const 192
        i32.add
        local.set 6
      end
      global.get 1
      i32.eqz
      local.get 8
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        local.get 6
        local.get 7
        i32.const 0
        call $fn_591
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 6
      end
      local.get 7
      local.get 6
      i32.const 0
      i32.lt_s
      global.get 1
      select
      local.set 7
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 7
          br_if 1 (;@2;)
          local.get 3
          i32.const 15
          i32.and
          local.set 11
          local.get 6
          i32.eqz
          local.set 3
        end
        local.get 3
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 3
          local.get 11
          i32.const 2
          i32.eq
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
            local.get 8
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 19755
              i32.const 0
              call $fn_51
              i32.const 1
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
          local.get 8
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 14466
            call $fn_201
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 13
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          f64.load offset=240
          local.set 15
          local.get 2
          f64.load offset=232
          local.set 16
          local.get 2
          f64.load offset=224
          local.set 17
          local.get 2
          f64.load offset=216
          local.set 18
          local.get 2
          f64.load offset=256
          local.set 19
          local.get 4
          i32.const 1
          i32.and
          i32.eqz
          local.set 6
          i32.const 0
          local.set 3
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 6
            br_if 1 (;@3;)
            local.get 4
            i32.const 15
            i32.and
            local.set 9
            local.get 2
            f64.load offset=248
            i32.trunc_sat_f64_s
            local.set 12
            local.get 2
            f64.load offset=208
            i32.trunc_sat_f64_s
            local.set 7
            local.get 2
            f64.load offset=200
            i32.trunc_sat_f64_s
            local.set 10
            local.get 2
            f64.load offset=192
            i32.trunc_sat_f64_s
            local.set 6
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 11
                    br_table 0 (;@8;) 2 (;@6;) 3 (;@5;) 4 (;@4;) 5 (;@3;)
                  end
                  local.get 2
                  local.get 6
                  i32.store offset=96
                  local.get 2
                  local.get 7
                  i32.store offset=84
                  local.get 2
                  local.get 6
                  i32.const 31
                  i32.shr_u
                  i32.const 4
                  i32.or
                  i32.store offset=92
                  local.get 2
                  local.get 10
                  i32.const 3
                  i32.mul
                  i32.const 29168
                  i32.add
                  i32.store offset=88
                  local.get 2
                  local.get 12
                  i32.const 3
                  i32.mul
                  i32.const 29136
                  i32.add
                  i32.store offset=80
                  local.get 2
                  i32.const 80
                  i32.add
                  local.set 6
                  local.get 2
                  i32.const 272
                  i32.add
                  local.set 3
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 3
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 3
                  i32.const 64
                  i32.const 24085
                  local.get 6
                  call $fn_103
                  i32.const 3
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                  local.set 3
                end
                global.get 1
                i32.eqz
                br_if 3 (;@3;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=128
                local.get 2
                local.get 7
                i32.store offset=120
                local.get 2
                local.get 6
                i32.const 31
                i32.shr_u
                i32.const 4
                i32.or
                i32.store offset=124
                local.get 2
                local.get 10
                i32.const 3
                i32.mul
                i32.const 29168
                i32.add
                i32.store offset=116
                local.get 2
                local.get 12
                i32.const 3
                i32.mul
                i32.const 29136
                i32.add
                i32.store offset=112
                local.get 2
                i32.const 272
                i32.add
                local.set 6
                local.get 2
                i32.const 112
                i32.add
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 6
                i32.const 64
                i32.const 18443
                local.get 3
                call $fn_103
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                i32.const 3
                i32.ne
                local.tee 7
                br_if 3 (;@3;)
                local.get 3
                local.get 6
                i32.add
                local.tee 6
                i32.const 32
                i32.store8
                local.get 3
                i32.const 1
                i32.add
                local.set 3
                br 3 (;@3;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 6
              i32.store offset=160
              local.get 2
              i32.const 272
              i32.add
              local.set 9
              i32.const 18414
              i32.const 18408
              local.get 6
              i32.const 10000
              i32.lt_u
              select
              local.set 3
              local.get 2
              i32.const 160
              i32.add
              local.set 6
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 5
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 9
              i32.const 64
              local.get 3
              local.get 6
              call $fn_103
              i32.const 5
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
              local.get 2
              local.get 7
              i32.store offset=148
              local.get 2
              local.get 10
              i32.const 1
              i32.add
              i32.store offset=144
              local.get 3
              local.get 9
              i32.add
              local.set 6
              local.get 2
              i32.const 144
              i32.add
              local.set 9
              i32.const 64
              local.get 3
              i32.sub
              local.set 7
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 6
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 6
              local.get 7
              i32.const 19324
              local.get 9
              call $fn_103
              i32.const 6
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
              local.get 3
              local.get 6
              i32.add
              local.set 3
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 7
            i32.store offset=180
            local.get 2
            local.get 10
            i32.const 1
            i32.add
            i32.store offset=176
            local.get 2
            local.get 6
            i32.store offset=188
            local.get 2
            local.get 6
            i32.const 31
            i32.shr_u
            i32.const 4
            i32.or
            i32.store offset=184
            local.get 2
            i32.const 272
            i32.add
            local.set 6
            local.get 2
            i32.const 176
            i32.add
            local.set 3
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 7
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 6
            i32.const 64
            i32.const 18428
            local.get 3
            call $fn_103
            i32.const 7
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
            local.get 9
            i32.const 3
            i32.ne
            local.tee 7
            br_if 1 (;@3;)
            local.get 3
            local.get 6
            i32.add
            local.tee 6
            i32.const 8236
            i32.store16 align=1
            local.get 3
            i32.const 2
            i32.add
            local.set 3
          end
        end
        local.get 4
        local.get 4
        i32.const 2
        i32.and
        i32.eqz
        global.get 1
        select
        local.set 4
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 4
            br_if 1 (;@3;)
            local.get 16
            i32.trunc_sat_f64_s
            local.set 6
            local.get 17
            i32.trunc_sat_f64_s
            local.set 7
            local.get 18
            i32.trunc_sat_f64_s
            local.set 4
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  block  ;; label = @8
                    local.get 11
                    br_table 0 (;@8;) 2 (;@6;) 3 (;@5;) 4 (;@4;) 5 (;@3;)
                  end
                  local.get 2
                  local.get 6
                  i32.store offset=8
                  local.get 2
                  local.get 7
                  i32.store offset=4
                  local.get 2
                  local.get 4
                  i32.store
                  i32.const 64
                  local.get 3
                  i32.sub
                  local.set 6
                  local.get 2
                  i32.const 272
                  i32.add
                  local.get 3
                  i32.add
                  local.set 4
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 4
                  local.get 6
                  i32.const 19471
                  local.get 2
                  call $fn_103
                  i32.const 8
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
                  local.get 3
                  local.get 4
                  i32.add
                  local.set 3
                  br 4 (;@3;)
                end
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 2
                local.get 6
                i32.store offset=40
                local.get 2
                local.get 7
                i32.store offset=36
                local.get 2
                local.get 4
                i32.store offset=32
                i32.const 64
                local.get 3
                i32.sub
                local.set 6
                local.get 2
                i32.const 32
                i32.add
                local.set 9
                local.get 2
                i32.const 272
                i32.add
                local.tee 7
                local.get 3
                i32.add
                local.set 4
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 9
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 4
                local.get 6
                i32.const 19471
                local.get 9
                call $fn_103
                i32.const 9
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
                local.get 7
                local.get 3
                local.get 4
                i32.add
                local.tee 3
                i32.add
                i32.const 45
                i32.const 43
                local.get 19
                i32.trunc_sat_f64_s
                local.tee 4
                i32.const 0
                i32.lt_s
                select
                i32.store8
                local.get 2
                local.get 4
                i32.const 31
                i32.shr_s
                local.tee 6
                local.get 4
                i32.xor
                local.get 6
                i32.sub
                local.tee 4
                i32.const 60
                i32.div_u
                local.tee 6
                i32.store offset=16
                local.get 2
                local.get 6
                i32.const -60
                i32.mul
                local.get 4
                i32.add
                i32.store offset=20
                local.get 7
                local.get 3
                i32.const 1
                i32.add
                local.tee 4
                i32.add
                local.set 6
                local.get 2
                i32.const 16
                i32.add
                local.set 7
                i32.const 63
                local.get 3
                i32.sub
                local.set 3
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 10
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 6
                local.get 3
                i32.const 18419
                local.get 7
                call $fn_103
                i32.const 10
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 3
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 3
                local.get 4
                i32.add
                local.set 3
                br 3 (;@3;)
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 2
              local.get 15
              i32.trunc_sat_f64_s
              i32.store offset=60
              local.get 2
              local.get 6
              i32.store offset=56
              local.get 2
              local.get 7
              i32.store offset=52
              local.get 2
              local.get 4
              i32.store offset=48
              i32.const 64
              local.get 3
              i32.sub
              local.set 6
              local.get 2
              i32.const 48
              i32.add
              local.set 7
              local.get 2
              i32.const 272
              i32.add
              local.get 3
              i32.add
              local.set 4
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 11
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 4
              local.get 6
              i32.const 19099
              local.get 7
              call $fn_103
              i32.const 11
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 4
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.add
              local.set 3
              br 2 (;@3;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 2
            local.get 6
            i32.store offset=72
            local.get 2
            local.get 7
            i32.store offset=68
            local.get 2
            i32.const 65
            i32.const 80
            local.get 4
            i32.const 12
            i32.lt_s
            select
            i32.store offset=76
            local.get 2
            local.get 4
            i32.const 11
            i32.add
            i32.const 12
            i32.rem_s
            i32.const 1
            i32.add
            i32.store offset=64
            i32.const 64
            local.get 3
            i32.sub
            local.set 6
            local.get 2
            i32.const -64
            i32.sub
            local.set 7
            local.get 2
            i32.const 272
            i32.add
            local.get 3
            i32.add
            local.set 4
          end
          global.get 1
          i32.eqz
          local.get 8
          i32.const 12
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 4
            local.get 6
            i32.const 19792
            local.get 7
            call $fn_103
            i32.const 12
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 4
          end
          local.get 3
          local.get 3
          local.get 4
          i32.add
          global.get 1
          select
          local.set 3
        end
        local.get 4
        local.get 2
        i32.const 272
        i32.add
        global.get 1
        select
        local.set 4
        global.get 1
        i32.eqz
        local.get 8
        i32.const 13
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
          local.get 3
          call $fn_362
          i32.const 13
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 13
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 336
        i32.add
        global.set 0
        local.get 13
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
    local.get 7
    i32.store offset=28
    local.get 5
    local.get 9
    i32.store offset=32
    local.get 5
    local.get 10
    i32.store offset=36
    local.get 5
    local.get 13
    i64.store offset=40 align=4
    local.get 5
    local.get 11
    i32.store offset=48
    local.get 5
    local.get 12
    i32.store offset=52
    local.get 5
    local.get 15
    f64.store offset=56 align=4
    local.get 5
    local.get 16
    f64.store offset=64 align=4
    local.get 5
    local.get 17
    f64.store offset=72 align=4
    local.get 5
    local.get 18
    f64.store offset=80 align=4
    local.get 5
    local.get 19
    f64.store offset=88 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 96
    i32.add
    i32.store
    i64.const 0)
  ;; Function 851
  (func $fn_851 (type 54) (param i32 i32) (result f64)
    (local i32 i32 f64)
    loop  ;; label = @1
      local.get 2
      i32.const 7
      i32.ne
      if  ;; label = @2
        local.get 0
        local.get 2
        i32.const 3
        i32.shl
        i32.add
        local.tee 3
        f64.load
        local.tee 4
        i64.reinterpret_f64
        i64.const 9223372036854775807
        i64.and
        i64.const 9218868437227405311
        i64.gt_u
        if  ;; label = @3
          f64.const nan (;=nan;)
          return
        else
          local.get 3
          local.get 4
          f64.trunc
          f64.store
          block  ;; label = @4
            local.get 2
            br_if 0 (;@4;)
            local.get 0
            f64.load
            local.tee 4
            f64.const 0x0p+0 (;=0;)
            f64.ge
            i32.eqz
            local.get 4
            f64.const 0x1.9p+6 (;=100;)
            f64.lt
            i32.eqz
            i32.or
            br_if 0 (;@4;)
            local.get 0
            local.get 4
            f64.const 0x1.dbp+10 (;=1900;)
            f64.add
            f64.store
          end
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 2 (;@1;)
        end
        unreachable
      end
    end
    local.get 0
    local.get 1
    call $fn_589)
  ;; Function 852
  ;; Initial table slot: 222
  (func $fn_852 (type 2) (param i32 i64 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 f64)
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
      i32.load offset=16
      local.set 4
      local.get 5
      i32.load offset=20
      local.set 10
      local.get 5
      i64.load offset=24 align=4
      local.set 23
      local.get 5
      i32.load offset=32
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
        local.set 14
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 2
        i32.const 256
        i32.sub
        local.tee 4
        global.set 0
        local.get 3
        i64.load
        local.set 23
        i64.const 25769803776
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 14
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 23
        call $fn_41
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 23
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 2
      local.get 23
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.ne
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 23
          i32.wrap_i64
          local.tee 2
          i32.load offset=4
          local.tee 9
          i32.const 2147483647
          i32.and
          local.tee 3
          i32.const 127
          i32.ge_u
          local.set 5
          i32.const 127
          local.get 3
          local.get 5
          select
          local.set 7
          local.get 2
          i32.const 16
          i32.add
          local.set 5
          i32.const 0
          local.set 3
          local.get 9
          i32.const 0
          i32.ge_s
          local.set 9
          loop  ;; label = @4
            local.get 3
            local.get 7
            i32.ne
            if  ;; label = @5
              local.get 3
              local.get 4
              i32.add
              i32.const 45
              i32.const 120
              block (result i32)  ;; label = @6
                local.get 9
                i32.eqz
                if  ;; label = @7
                  local.get 5
                  local.get 3
                  i32.const 1
                  i32.shl
                  i32.add
                  i32.load16_u
                  br 1 (;@6;)
                end
                local.get 3
                local.get 5
                i32.add
                i32.load8_u
              end
              local.tee 2
              i32.const 8722
              i32.eq
              select
              local.get 2
              local.get 2
              i32.const 255
              i32.gt_u
              select
              i32.store8
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          i32.const 0
          local.set 3
          local.get 4
          local.get 7
          i32.add
          i32.const 0
          i32.store8
          local.get 4
          i32.const 0
          i32.store offset=128
          loop  ;; label = @4
            local.get 3
            i32.const 9
            i32.ne
            if  ;; label = @5
              local.get 4
              i32.const 208
              i32.add
              local.get 3
              i32.const 2
              i32.shl
              i32.add
              local.get 3
              i32.const 2
              i32.eq
              i32.store
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 1 (;@4;)
            end
          end
          block  ;; label = @4
            block  ;; label = @5
              block  ;; label = @6
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        i32.load8_u
                        local.tee 2
                        i32.const 43
                        i32.sub
                        br_table 0 (;@10;) 1 (;@9;) 0 (;@10;) 1 (;@9;)
                      end
                      local.get 4
                      i32.const 1
                      i32.store offset=128
                      local.get 4
                      local.get 4
                      i32.const 128
                      i32.add
                      local.get 4
                      i32.const 208
                      i32.add
                      i32.const 6
                      i32.const 6
                      call $fn_144
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 2
                      i32.const 45
                      i32.ne
                      br_if 1 (;@8;)
                      local.get 4
                      i32.load offset=208
                      local.tee 2
                      i32.eqz
                      br_if 2 (;@7;)
                      local.get 4
                      i32.const 0
                      local.get 2
                      i32.sub
                      i32.store offset=208
                      br 1 (;@8;)
                    end
                    local.get 4
                    local.get 4
                    i32.const 128
                    i32.add
                    local.get 4
                    i32.const 208
                    i32.add
                    i32.const 4
                    i32.const 4
                    call $fn_144
                    i32.eqz
                    br_if 1 (;@7;)
                  end
                  block  ;; label = @8
                    local.get 4
                    local.get 4
                    i32.load offset=128
                    local.tee 2
                    i32.add
                    i32.load8_u
                    local.tee 3
                    i32.const 45
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 2
                    i32.const 1
                    i32.add
                    i32.store offset=128
                    local.get 4
                    local.get 4
                    i32.const 128
                    i32.add
                    local.tee 7
                    local.get 4
                    i32.const 208
                    i32.add
                    local.tee 5
                    i32.const 4
                    i32.or
                    i32.const 2
                    i32.const 2
                    call $fn_144
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 4
                    i32.load offset=212
                    local.tee 2
                    i32.const 0
                    i32.le_s
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 2
                    i32.const 1
                    i32.sub
                    i32.store offset=212
                    local.get 4
                    local.get 4
                    i32.load offset=128
                    local.tee 2
                    i32.add
                    i32.load8_u
                    local.tee 3
                    i32.const 45
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 2
                    i32.const 1
                    i32.add
                    i32.store offset=128
                    local.get 4
                    local.get 7
                    local.get 5
                    i32.const 8
                    i32.or
                    i32.const 2
                    i32.const 2
                    call $fn_144
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 4
                    i32.load offset=216
                    i32.const 0
                    i32.le_s
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 4
                    i32.load offset=128
                    local.tee 2
                    i32.add
                    i32.load8_u
                    local.set 3
                  end
                  i32.const 0
                  local.set 7
                  block  ;; label = @8
                    local.get 3
                    i32.const 255
                    i32.and
                    i32.const 84
                    i32.ne
                    br_if 0 (;@8;)
                    i32.const 1
                    local.set 7
                    local.get 4
                    local.get 2
                    i32.const 1
                    i32.add
                    i32.store offset=128
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 4
                        local.get 4
                        i32.const 128
                        i32.add
                        local.tee 3
                        local.get 4
                        i32.const 208
                        i32.add
                        i32.const 12
                        i32.or
                        i32.const 2
                        i32.const 2
                        call $fn_144
                        i32.eqz
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 4
                        i32.load offset=128
                        local.tee 2
                        i32.add
                        i32.load8_u
                        i32.const 58
                        i32.ne
                        br_if 0 (;@10;)
                        local.get 4
                        local.get 2
                        i32.const 1
                        i32.add
                        i32.store offset=128
                        local.get 4
                        local.get 3
                        local.get 4
                        i32.const 224
                        i32.add
                        i32.const 2
                        i32.const 2
                        call $fn_144
                        br_if 1 (;@9;)
                      end
                      local.get 4
                      i32.const 100
                      i32.store offset=220
                      br 3 (;@6;)
                    end
                    local.get 4
                    local.get 4
                    i32.load offset=128
                    local.tee 2
                    i32.add
                    i32.load8_u
                    local.tee 3
                    i32.const 58
                    i32.ne
                    br_if 0 (;@8;)
                    local.get 4
                    local.get 2
                    i32.const 1
                    i32.add
                    i32.store offset=128
                    local.get 4
                    local.get 4
                    i32.const 128
                    i32.add
                    local.tee 2
                    local.get 4
                    i32.const 228
                    i32.add
                    i32.const 2
                    i32.const 2
                    call $fn_144
                    i32.eqz
                    br_if 1 (;@7;)
                    local.get 4
                    local.get 2
                    local.get 4
                    i32.const 232
                    i32.add
                    call $fn_845
                    local.get 4
                    local.get 4
                    i32.load offset=128
                    i32.add
                    i32.load8_u
                    local.set 3
                  end
                  local.get 3
                  i32.const 255
                  i32.and
                  i32.eqz
                  br_if 1 (;@6;)
                  local.get 4
                  local.get 4
                  i32.const 128
                  i32.add
                  local.get 4
                  i32.const 240
                  i32.add
                  i32.const 1
                  call $fn_588
                  i32.eqz
                  br_if 0 (;@7;)
                  local.get 4
                  local.get 4
                  i32.load offset=128
                  i32.add
                  i32.load8_u
                  br_if 0 (;@7;)
                  i32.const 0
                  local.set 7
                  br 1 (;@6;)
                end
                local.get 4
                i32.const 0
                i32.store offset=248
                local.get 4
                i32.const 1
                i32.store offset=216
                local.get 4
                i64.const 4294969297
                i64.store offset=208
                i32.const 3
                local.set 3
                loop  ;; label = @7
                  local.get 3
                  i32.const 9
                  i32.ne
                  if  ;; label = @8
                    local.get 4
                    i32.const 208
                    i32.add
                    local.get 3
                    i32.const 2
                    i32.shl
                    i32.add
                    i32.const 0
                    i32.store
                    local.get 3
                    i32.const 1
                    i32.add
                    local.set 3
                    br 1 (;@7;)
                  end
                end
                local.get 4
                i32.const 232
                i32.add
                local.set 16
                local.get 4
                i32.const 228
                i32.add
                local.set 17
                local.get 4
                i32.const 224
                i32.add
                local.set 18
                local.get 4
                i32.const 240
                i32.add
                local.set 15
                i32.const 1
                local.set 7
                i32.const 0
                local.set 5
                i32.const 0
                local.set 9
                loop  ;; label = @7
                  local.get 4
                  i32.load offset=220
                  local.set 2
                  local.get 4
                  i32.load offset=240
                  local.set 8
                  block  ;; label = @8
                    loop  ;; label = @9
                      local.get 4
                      i32.load offset=248
                      local.set 3
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 3
                          local.get 4
                          i32.add
                          i32.load8_u
                          local.tee 13
                          i32.const 32
                          i32.ne
                          if  ;; label = @12
                            local.get 13
                            if  ;; label = @13
                              local.get 4
                              local.get 3
                              i32.store offset=248
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 13
                                  i32.const 43
                                  i32.sub
                                  br_table 0 (;@15;) 1 (;@14;) 0 (;@15;) 1 (;@14;)
                                end
                                local.get 4
                                local.get 8
                                i32.store offset=240
                                local.get 4
                                local.get 2
                                i32.store offset=220
                                local.get 4
                                local.get 9
                                if (result i32)  ;; label = @15
                                  local.get 4
                                  local.get 4
                                  i32.const 248
                                  i32.add
                                  local.get 15
                                  i32.const 0
                                  call $fn_588
                                  if  ;; label = @16
                                    i32.const 0
                                    local.set 7
                                    i32.const 1
                                    local.set 9
                                    br 8 (;@8;)
                                  end
                                  local.get 4
                                  i32.load offset=248
                                else
                                  local.get 3
                                end
                                i32.const 1
                                i32.add
                                i32.store offset=248
                                local.get 4
                                local.get 4
                                i32.const 248
                                i32.add
                                local.get 4
                                i32.const 252
                                i32.add
                                i32.const 1
                                i32.const 0
                                call $fn_144
                                i32.eqz
                                br_if 6 (;@8;)
                                local.get 4
                                i32.load offset=252
                                local.set 3
                                local.get 13
                                i32.const 45
                                i32.eq
                                if  ;; label = @15
                                  local.get 3
                                  i32.eqz
                                  br_if 10 (;@5;)
                                  local.get 4
                                  i32.const 0
                                  local.get 3
                                  i32.sub
                                  local.tee 3
                                  i32.store offset=252
                                end
                                local.get 4
                                local.get 3
                                i32.store offset=208
                                i32.const 1
                                local.set 5
                                br 6 (;@8;)
                              end
                              local.get 4
                              local.get 4
                              i32.const 248
                              i32.add
                              local.tee 6
                              local.get 4
                              i32.const 252
                              i32.add
                              i32.const 1
                              i32.const 0
                              call $fn_144
                              if  ;; label = @14
                                local.get 4
                                local.get 8
                                i32.store offset=240
                                local.get 4
                                local.get 2
                                i32.store offset=220
                                local.get 4
                                i32.load offset=248
                                local.tee 8
                                local.get 4
                                i32.add
                                i32.load8_u
                                i32.const 58
                                i32.eq
                                if  ;; label = @15
                                  local.get 4
                                  local.get 4
                                  i32.load offset=252
                                  i32.store offset=220
                                  local.get 4
                                  local.get 8
                                  i32.const 1
                                  i32.add
                                  i32.store offset=248
                                  local.get 4
                                  local.get 6
                                  local.get 18
                                  i32.const 1
                                  i32.const 2
                                  call $fn_144
                                  i32.eqz
                                  br_if 10 (;@5;)
                                  local.get 4
                                  local.get 4
                                  i32.load offset=248
                                  local.tee 2
                                  i32.add
                                  i32.load8_u
                                  local.tee 3
                                  i32.const 58
                                  i32.eq
                                  if  ;; label = @16
                                    local.get 4
                                    local.get 2
                                    i32.const 1
                                    i32.add
                                    i32.store offset=248
                                    local.get 4
                                    local.get 6
                                    local.get 17
                                    i32.const 1
                                    i32.const 2
                                    call $fn_144
                                    i32.eqz
                                    br_if 11 (;@5;)
                                    local.get 4
                                    local.get 6
                                    local.get 16
                                    call $fn_845
                                    local.get 4
                                    local.get 4
                                    i32.load offset=248
                                    i32.add
                                    i32.load8_u
                                    local.set 3
                                  end
                                  i32.const 1
                                  local.set 9
                                  block  ;; label = @16
                                    local.get 3
                                    i32.const 255
                                    i32.and
                                    i32.const 43
                                    i32.sub
                                    br_table 0 (;@16;) 8 (;@8;) 0 (;@16;) 8 (;@8;)
                                  end
                                  i32.const 0
                                  local.get 7
                                  local.get 4
                                  local.get 4
                                  i32.const 248
                                  i32.add
                                  local.get 15
                                  i32.const 0
                                  call $fn_588
                                  select
                                  local.set 7
                                  br 7 (;@8;)
                                end
                                local.get 4
                                i32.load offset=252
                                local.set 2
                                local.get 5
                                local.get 8
                                local.get 3
                                i32.sub
                                i32.const 3
                                i32.lt_s
                                i32.or
                                i32.eqz
                                if  ;; label = @15
                                  local.get 4
                                  local.get 2
                                  i32.store offset=208
                                  i32.const 1
                                  local.set 5
                                  br 7 (;@8;)
                                end
                                local.get 5
                                local.get 2
                                i32.const 1
                                i32.sub
                                i32.const 31
                                i32.lt_u
                                i32.or
                                i32.eqz
                                if  ;; label = @15
                                  local.get 4
                                  i32.const 1900
                                  i32.const 0
                                  local.get 2
                                  i32.const 100
                                  i32.lt_s
                                  select
                                  local.get 2
                                  i32.add
                                  i32.const 100
                                  i32.const 0
                                  local.get 2
                                  i32.const 50
                                  i32.lt_s
                                  select
                                  i32.add
                                  i32.store offset=208
                                  i32.const 1
                                  local.set 5
                                  br 7 (;@8;)
                                end
                                local.get 10
                                i32.const 3
                                i32.eq
                                br_if 9 (;@5;)
                                local.get 4
                                i32.const 128
                                i32.add
                                local.get 10
                                i32.const 2
                                i32.shl
                                i32.add
                                local.get 2
                                i32.store
                                local.get 10
                                i32.const 1
                                i32.add
                                local.set 10
                                br 6 (;@8;)
                              end
                              local.get 4
                              i32.load offset=248
                              local.tee 19
                              local.get 4
                              i32.add
                              local.set 20
                              i32.const 0
                              local.set 6
                              loop  ;; label = @14
                                block  ;; label = @15
                                  local.get 6
                                  i32.const 12
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 6
                                    i32.const 3
                                    i32.mul
                                    i32.const 29168
                                    i32.add
                                    local.set 21
                                    i32.const 0
                                    local.set 3
                                    loop  ;; label = @17
                                      local.get 3
                                      local.get 20
                                      i32.add
                                      i32.load8_u
                                      local.tee 11
                                      i32.const 32
                                      i32.sub
                                      local.get 11
                                      local.get 11
                                      i32.const 97
                                      i32.sub
                                      i32.const 255
                                      i32.and
                                      i32.const 26
                                      i32.lt_u
                                      select
                                      i32.const 255
                                      i32.and
                                      local.get 3
                                      local.get 21
                                      i32.add
                                      i32.load8_u
                                      local.tee 11
                                      i32.const 32
                                      i32.sub
                                      local.get 11
                                      local.get 11
                                      i32.const 97
                                      i32.sub
                                      i32.const 255
                                      i32.and
                                      i32.const 26
                                      i32.lt_u
                                      select
                                      i32.const 255
                                      i32.and
                                      i32.ne
                                      br_if 2 (;@15;)
                                      local.get 3
                                      i32.const 2
                                      i32.eq
                                      local.get 3
                                      i32.const 1
                                      i32.add
                                      local.set 3
                                      i32.eqz
                                      br_if 0 (;@17;)
                                    end
                                    local.get 4
                                    local.get 8
                                    i32.store offset=240
                                    local.get 4
                                    local.get 2
                                    i32.store offset=220
                                    i32.const 1
                                    local.set 12
                                    local.get 4
                                    local.get 6
                                    i32.const 1
                                    i32.add
                                    i32.store offset=212
                                    local.get 4
                                    local.get 19
                                    i32.const 3
                                    i32.add
                                    i32.store offset=248
                                    local.get 4
                                    local.get 4
                                    i32.const 248
                                    i32.add
                                    i32.const 23269
                                    call $fn_844
                                    br 8 (;@8;)
                                  end
                                  local.get 9
                                  i32.eqz
                                  br_if 5 (;@10;)
                                  local.get 4
                                  local.get 4
                                  i32.const 248
                                  i32.add
                                  i32.const 19811
                                  call $fn_587
                                  if  ;; label = @16
                                    local.get 2
                                    i32.const 12
                                    i32.add
                                    local.get 2
                                    local.get 2
                                    i32.const 12
                                    i32.lt_s
                                    select
                                    local.set 2
                                    i32.const 1
                                    local.set 9
                                    br 7 (;@9;)
                                  end
                                  local.get 4
                                  local.get 4
                                  i32.const 248
                                  i32.add
                                  i32.const 19814
                                  call $fn_587
                                  i32.eqz
                                  br_if 5 (;@10;)
                                  local.get 2
                                  i32.const 0
                                  local.get 2
                                  i32.const 12
                                  i32.ne
                                  select
                                  local.set 2
                                  i32.const 1
                                  local.set 9
                                  br 6 (;@9;)
                                end
                                local.get 6
                                i32.const 1
                                i32.add
                                local.set 6
                                br 0 (;@14;)
                              end
                              unreachable
                            end
                          else
                            local.get 3
                            i32.const 1
                            i32.add
                            local.set 3
                            br 1 (;@11;)
                          end
                        end
                        local.get 4
                        local.get 8
                        i32.store offset=240
                        local.get 4
                        local.get 2
                        i32.store offset=220
                        local.get 10
                        local.get 5
                        local.get 12
                        i32.add
                        i32.add
                        i32.const 3
                        i32.gt_s
                        br_if 5 (;@5;)
                        block  ;; label = @11
                          block  ;; label = @12
                            block  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  local.get 10
                                  br_table 0 (;@15;) 1 (;@14;) 2 (;@13;) 3 (;@12;) 10 (;@5;)
                                end
                                local.get 5
                                br_if 3 (;@11;)
                                br 9 (;@5;)
                              end
                              local.get 4
                              i32.load offset=128
                              local.set 2
                              local.get 12
                              if  ;; label = @14
                                local.get 4
                                local.get 2
                                i32.store offset=216
                                br 3 (;@11;)
                              end
                              local.get 4
                              local.get 2
                              i32.store offset=212
                              br 2 (;@11;)
                            end
                            local.get 5
                            if  ;; label = @13
                              local.get 4
                              local.get 4
                              i64.load offset=128 align=4
                              i64.store offset=212 align=4
                              br 2 (;@11;)
                            end
                            local.get 12
                            if  ;; label = @13
                              local.get 4
                              local.get 4
                              i32.load offset=128
                              i32.store offset=216
                              i32.const 1900
                              i32.const 0
                              local.get 4
                              i32.load offset=132
                              local.tee 2
                              i32.const 100
                              i32.lt_s
                              select
                              local.set 3
                              local.get 4
                              local.get 2
                              local.get 3
                              i32.add
                              i32.const 100
                              i32.const 0
                              local.get 2
                              i32.const 50
                              i32.lt_s
                              select
                              i32.add
                              i32.store offset=208
                              br 2 (;@11;)
                            end
                            local.get 4
                            local.get 4
                            i64.load offset=128 align=4
                            i64.store offset=212 align=4
                            br 1 (;@11;)
                          end
                          local.get 4
                          local.get 4
                          i64.load offset=128 align=4
                          i64.store offset=212 align=4
                          i32.const 1900
                          i32.const 0
                          local.get 4
                          i32.load offset=136
                          local.tee 2
                          i32.const 100
                          i32.lt_s
                          select
                          local.set 3
                          local.get 4
                          local.get 2
                          local.get 3
                          i32.add
                          i32.const 100
                          i32.const 0
                          local.get 2
                          i32.const 50
                          i32.lt_s
                          select
                          i32.add
                          i32.store offset=208
                        end
                        local.get 4
                        i32.load offset=212
                        local.tee 2
                        i32.const 0
                        i32.le_s
                        br_if 5 (;@5;)
                        local.get 4
                        i32.load offset=216
                        i32.const 0
                        i32.le_s
                        br_if 5 (;@5;)
                        local.get 4
                        local.get 2
                        i32.const 1
                        i32.sub
                        i32.store offset=212
                        br 4 (;@6;)
                      end
                      i32.const 0
                      local.set 3
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 3
                          i32.const 18
                          i32.eq
                          br_if 1 (;@10;)
                          local.get 3
                          i32.const 3
                          i32.shl
                          local.set 6
                          local.get 3
                          i32.const 1
                          i32.add
                          local.set 3
                          local.get 4
                          local.get 4
                          i32.const 248
                          i32.add
                          local.get 6
                          i32.const 31168
                          i32.add
                          local.tee 6
                          call $fn_587
                          i32.eqz
                          br_if 0 (;@11;)
                        end
                        local.get 6
                        i32.load16_s offset=6
                        local.set 8
                        i32.const 0
                        local.set 7
                        br 1 (;@9;)
                      end
                    end
                    local.get 4
                    local.get 8
                    i32.store offset=240
                    local.get 4
                    local.get 2
                    i32.store offset=220
                    block  ;; label = @9
                      block  ;; label = @10
                        local.get 13
                        i32.const 40
                        i32.sub
                        br_table 0 (;@10;) 5 (;@5;) 1 (;@9;)
                      end
                      i32.const 0
                      local.set 2
                      local.get 4
                      i32.load offset=248
                      local.set 3
                      block  ;; label = @10
                        loop  ;; label = @11
                          local.get 3
                          local.get 4
                          i32.add
                          i32.load8_u
                          local.tee 8
                          i32.eqz
                          br_if 1 (;@10;)
                          local.get 3
                          i32.const 1
                          i32.add
                          local.set 3
                          local.get 8
                          i32.const 40
                          i32.eq
                          local.get 2
                          i32.add
                          local.get 8
                          i32.const 41
                          i32.eq
                          i32.sub
                          local.tee 2
                          br_if 0 (;@11;)
                        end
                        local.get 4
                        local.get 3
                        i32.store offset=248
                        br 2 (;@8;)
                      end
                      local.get 4
                      local.get 3
                      i32.store offset=248
                      local.get 2
                      i32.const 0
                      i32.le_s
                      br_if 1 (;@8;)
                      br 4 (;@5;)
                    end
                    local.get 9
                    local.get 5
                    local.get 12
                    i32.add
                    i32.add
                    i32.const 0
                    local.get 10
                    i32.sub
                    i32.ne
                    br_if 3 (;@5;)
                    local.get 4
                    local.get 4
                    i32.const 248
                    i32.add
                    i32.const 23279
                    call $fn_844
                  end
                  local.get 4
                  i32.load offset=248
                  local.set 2
                  loop  ;; label = @8
                    local.get 2
                    local.tee 3
                    i32.const 1
                    i32.add
                    local.set 2
                    local.get 3
                    local.get 4
                    i32.add
                    i32.load8_u
                    i32.const 252
                    i32.and
                    i32.const 44
                    i32.eq
                    br_if 0 (;@8;)
                  end
                  local.get 4
                  local.get 3
                  i32.store offset=248
                  br 0 (;@7;)
                end
                unreachable
              end
              i32.const 1
              local.set 3
              i32.const 1
              local.set 2
              loop  ;; label = @6
                local.get 3
                i32.const 6
                i32.ne
                if  ;; label = @7
                  local.get 2
                  local.get 3
                  i32.const 2
                  i32.shl
                  local.tee 2
                  local.get 4
                  i32.const 208
                  i32.add
                  i32.add
                  i32.load
                  local.set 6
                  i32.const 0
                  local.get 6
                  local.get 2
                  i32.load offset=31136
                  i32.le_s
                  select
                  local.set 2
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  br 1 (;@6;)
                end
              end
              block  ;; label = @6
                local.get 4
                i32.load offset=220
                i32.const 24
                i32.eq
                if  ;; label = @7
                  i64.const -42949672960
                  local.set 1
                  local.get 4
                  i32.load offset=232
                  local.get 4
                  i32.load offset=224
                  local.get 4
                  i32.load offset=228
                  i32.or
                  i32.or
                  br_if 3 (;@4;)
                  local.get 2
                  br_if 1 (;@6;)
                  br 3 (;@4;)
                end
                local.get 2
                i32.eqz
                br_if 1 (;@5;)
              end
              i32.const 0
              local.set 3
              loop  ;; label = @6
                local.get 3
                i32.const 7
                i32.ne
                if  ;; label = @7
                  local.get 4
                  i32.const 128
                  i32.add
                  local.get 3
                  i32.const 3
                  i32.shl
                  i32.add
                  local.get 4
                  i32.const 208
                  i32.add
                  local.get 3
                  i32.const 2
                  i32.shl
                  i32.add
                  i32.load
                  f64.convert_i32_s
                  f64.store
                  local.get 3
                  i32.const 1
                  i32.add
                  local.set 3
                  br 1 (;@6;)
                end
              end
              block  ;; label = @6
                local.get 4
                i32.const 128
                i32.add
                local.get 7
                call $fn_589
                local.get 4
                i32.load offset=240
                i32.const 60000
                i32.mul
                f64.convert_i32_s
                f64.sub
                local.tee 25
                f64.const -0x1p+31 (;=-2.14748e+09;)
                f64.ge
                local.get 25
                f64.const 0x1.fffffffcp+30 (;=2.14748e+09;)
                f64.le
                i32.and
                i32.eqz
                if  ;; label = @7
                  local.get 25
                  i64.reinterpret_f64
                  local.set 1
                  br 1 (;@6;)
                end
                local.get 25
                i64.reinterpret_f64
                local.tee 1
                local.get 25
                i32.trunc_sat_f64_s
                local.tee 2
                f64.convert_i32_s
                i64.reinterpret_f64
                i64.ne
                br_if 0 (;@6;)
                local.get 2
                i64.extend_i32_u
                local.set 1
                br 2 (;@4;)
              end
              i64.const -42949672960
              local.get 1
              i64.const 9221120279990763520
              i64.sub
              local.get 25
              i64.reinterpret_f64
              i64.const 9223372036854775807
              i64.and
              i64.const 9218868437227405312
              i64.gt_u
              select
              local.set 1
              br 1 (;@4;)
            end
            i64.const -42949672960
            local.set 1
          end
        end
        global.get 1
        i32.eqz
        local.get 14
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 23
          call $fn_20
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
        local.get 4
        i32.const 256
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
    local.get 10
    i32.store offset=20
    local.get 3
    local.get 23
    i64.store offset=24 align=4
    local.get 3
    local.get 12
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
  ;; Function 853
  (func $fn_853 (type 102) (result i64)
    (local i32 i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 0
    global.set 0
    local.get 0
    call $via_QTS_NewContext_658
    local.get 0
    i64.load
    local.set 2
    local.get 0
    i32.load offset=8
    local.get 0
    i32.const 16
    i32.add
    global.set 0
    i32.const 1000
    i32.div_s
    i64.extend_i32_s
    local.get 2
    i64.const 1000
    i64.mul
    i64.add)
  ;; Function 854
  ;; Direct call path from QTS_Eval
  (func $via_QTS_Eval_854 (type 4) (param i32) (result i32)
    (local i32)
    i32.const 1
    local.set 1
    local.get 0
    call $via_QTS_Eval_592
    if (result i32)  ;; label = @1
      i32.const 1
    else
      local.get 0
      i32.const 44032
      i32.const 44752
      i32.const 22
      call $via_QTS_Eval_439
    end)
  ;; Function 855
  (func $fn_855 (type 10) (param i32 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=4
      local.set 2
      local.get 3
      i32.load offset=8
      local.set 5
      local.get 3
      i32.load offset=12
      local.set 6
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 6
        global.set 0
        local.get 1
        i32.wrap_i64
        local.tee 3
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
        i32.const -204
        i32.or
        local.tee 5
        local.get 2
        i32.add
        i32.load
        local.set 2
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            loop  ;; label = @5
              local.get 2
              i32.eqz
              br_if 2 (;@3;)
              local.get 4
              local.get 2
              i32.const 3
              i32.shl
              i32.add
              local.tee 5
              i32.const 8
              i32.sub
              local.set 2
              local.get 5
              i32.const 4
              i32.sub
              i32.load
              i32.const 50
              i32.ne
              if  ;; label = @6
                local.get 2
                i32.load
                i32.const 67108863
                i32.and
                local.set 2
                br 1 (;@5;)
              end
            end
            local.get 6
            local.get 2
            i32.store offset=12
            local.get 2
            i32.eqz
            br_if 1 (;@3;)
            local.get 2
            i32.load
            i32.const 26
            i32.shr_u
            i32.const 60
            i32.and
            local.set 2
            local.get 6
            i32.const 12
            i32.add
            local.set 5
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 3
            local.get 5
            local.get 2
            call $fn_414
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 0
          end
          global.get 1
          i32.const 1
          local.get 0
          select
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 3
          i32.load16_u offset=4
          i32.const 65279
          i32.and
          i32.store16 offset=4
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 6
        i32.const 16
        i32.add
        global.set 0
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
    local.get 2
    i32.store offset=4
    local.get 4
    local.get 5
    i32.store offset=8
    local.get 4
    local.get 6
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
  ;; Function 856
  (func $fn_856 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64 i64)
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
      local.set 6
      local.get 4
      i64.load offset=20 align=4
      local.set 12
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
      i64.load offset=40 align=4
      local.set 13
      local.get 4
      i32.load offset=48
      local.set 10
      local.get 4
      i64.load offset=52 align=4
      local.set 14
      local.get 4
      i32.load offset=60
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
        local.set 5
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 6
        i32.const 32
        i32.sub
        local.tee 7
        global.set 0
        i64.const 12884901888
        local.set 14
        local.get 0
        i32.load
        local.set 8
        i64.const 12884901888
        local.set 13
      end
      block  ;; label = @2
        local.get 1
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 6
          i32.const -1
          global.get 1
          select
          local.set 6
          global.get 1
          i32.eqz
          local.get 5
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 8
            call $fn_67
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 13
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 13
            i64.const 25769803776
            i64.eq
            local.tee 3
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 1
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 13
            i32.const 0
            call $fn_227
            i32.const 1
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 9
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 8
            local.get 13
            call $fn_20
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          global.get 1
          i32.const 1
          local.get 9
          select
          i32.eqz
          br_if 1 (;@2;)
          global.get 1
          i32.eqz
          local.get 5
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 8
            call $fn_67
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 14
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 14
            i64.const 25769803776
            i64.eq
            local.tee 3
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 8
            local.get 13
            i32.const 116
            local.get 14
            i32.const 16384
            call $fn_31
            i32.const 4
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
            i32.const 0
            i32.lt_s
            local.tee 3
            br_if 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 0
          i32.const 8
          i32.add
          local.set 9
          i32.const 0
          local.set 6
        end
        block  ;; label = @3
          block  ;; label = @4
            loop  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 9
                i32.load
                i32.const -126
                i32.eq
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
                  local.get 0
                  i32.load offset=12
                  local.get 7
                  local.get 9
                  i64.load offset=16
                  i64.store offset=24
                  local.get 7
                  local.get 9
                  i64.load offset=8
                  i64.store offset=16
                  local.get 7
                  local.get 9
                  i64.load
                  i64.store offset=8
                  local.get 0
                  i64.load offset=16
                  local.set 12
                  i32.const 1
                  i32.add
                  local.set 10
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      local.get 1
                      global.get 1
                      i32.const 2
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 12
                          i64.const -38654705664
                          i64.ge_u
                          local.tee 3
                          if  ;; label = @12
                            local.get 12
                            i32.wrap_i64
                            local.tee 11
                            i32.load
                            i32.const 1
                            i32.add
                            local.set 3
                            local.get 11
                            local.get 3
                            i32.store
                          end
                        end
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 5
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 8
                          local.get 14
                          local.get 6
                          local.get 12
                          i32.const 16388
                          call $fn_197
                          i32.const 5
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          i32.const 0
                          i32.lt_s
                          local.tee 3
                          br_if 3 (;@8;)
                          local.get 7
                          i32.const 8
                          i32.add
                          local.set 11
                          local.get 7
                          i32.const 4
                          i32.add
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 6
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          i32.const 96
                          i32.const 0
                          local.get 10
                          local.get 11
                          local.get 3
                          call $fn_464
                          i32.const 6
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          block (result i64)  ;; label = @12
                            local.get 3
                            i32.eqz
                            local.tee 3
                            if  ;; label = @13
                              local.get 7
                              i64.load offset=16
                              br 1 (;@12;)
                            end
                            local.get 7
                            i64.const 12884901888
                            i64.store offset=16
                            i64.const 12884901888
                          end
                          local.set 12
                        end
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 7
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 8
                          local.get 13
                          local.get 6
                          local.get 12
                          i32.const 16388
                          call $fn_197
                          i32.const 7
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 3
                          i32.const 0
                          i32.lt_s
                          local.tee 3
                          br_if 3 (;@8;)
                          local.get 0
                          i32.load offset=24
                          i32.const 96
                          i32.ne
                          local.tee 3
                          br_if 2 (;@9;)
                        end
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 8
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 8
                          local.get 14
                          call $fn_855
                          i32.const 8
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 9
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 8
                          local.get 13
                          call $fn_855
                          i32.const 9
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
                          local.get 6
                          i32.const 1
                          i32.add
                          i32.store
                          br 8 (;@3;)
                        end
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 10
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 8
                        local.get 12
                        call $fn_20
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
                        i64.const 12884901888
                        i64.store offset=16
                        local.get 7
                        i32.const 8
                        i32.add
                        local.set 11
                        local.get 7
                        i32.const 4
                        i32.add
                        local.set 3
                      end
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 11
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        i32.const 96
                        i32.const 1
                        local.get 10
                        local.get 11
                        local.get 3
                        call $fn_464
                        i32.const 11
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
                        br_if 2 (;@8;)
                        local.get 7
                        i64.load offset=16
                        local.tee 12
                        i32.wrap_i64
                        i32.load offset=4
                        i32.const 2147483647
                        i32.and
                        i32.const 1
                        local.get 6
                        select
                        local.set 3
                      end
                      block  ;; label = @10
                        local.get 3
                        global.get 1
                        i32.const 2
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          global.get 1
                          i32.eqz
                          local.get 5
                          i32.const 12
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 0
                            local.get 12
                            i32.const 1
                            call $fn_227
                            i32.const 12
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                            local.set 10
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 0
                            i32.load
                            local.set 3
                          end
                          global.get 1
                          i32.eqz
                          local.get 5
                          i32.const 13
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            local.get 3
                            local.get 12
                            call $fn_20
                            i32.const 13
                            global.get 1
                            i32.const 1
                            i32.eq
                            br_if 11 (;@1;)
                            drop
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 10
                            br_if 4 (;@8;)
                            local.get 6
                            i32.eqz
                            local.set 3
                          end
                          local.get 3
                          global.get 1
                          i32.const 2
                          i32.eq
                          i32.or
                          if  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 0
                              i32.load offset=24
                              i32.const 96
                              i32.eq
                              br_if 10 (;@3;)
                              local.get 0
                              i32.load offset=52
                              local.set 3
                            end
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 14
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 3
                              i32.const 62
                              call $fn_21
                              i32.const 14
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                            global.get 1
                            i32.eqz
                            local.get 5
                            i32.const 15
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 0
                              i32.const 96
                              call $fn_30
                              i32.const 15
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 6
                            i32.const 1
                            i32.add
                            local.set 6
                            br 2 (;@10;)
                          end
                        end
                        global.get 1
                        i32.eqz
                        if  ;; label = @11
                          local.get 0
                          i32.load
                          local.set 3
                        end
                        global.get 1
                        i32.eqz
                        local.get 5
                        i32.const 16
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 3
                          local.get 12
                          call $fn_20
                          i32.const 16
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 0
                        i32.load offset=24
                        i32.const 96
                        i32.eq
                        local.tee 3
                        br_if 6 (;@4;)
                      end
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 17
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      call $fn_24
                      i32.const 17
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.const 1
                    local.get 3
                    select
                    i32.eqz
                    br_if 0 (;@8;)
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 18
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      call $fn_167
                      i32.const 18
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      br_if 1 (;@8;)
                      local.get 9
                      i32.load
                      i32.const 125
                      i32.ne
                      local.set 3
                    end
                    local.get 3
                    global.get 1
                    i32.const 2
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      global.get 1
                      i32.eqz
                      local.get 5
                      i32.const 19
                      i32.eq
                      i32.or
                      if  ;; label = @10
                        local.get 0
                        i32.const 11569
                        i32.const 0
                        call $via_QTS_Dump_28
                        i32.const 19
                        global.get 1
                        i32.const 1
                        i32.eq
                        br_if 9 (;@1;)
                        drop
                      end
                      global.get 1
                      i32.eqz
                      br_if 1 (;@8;)
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 20
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 9
                      call $via_QTS_Dump_270
                      i32.const 20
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
                      i32.const 0
                      i32.store offset=32
                      local.get 0
                      i32.load offset=44
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    local.get 5
                    i32.const 21
                    i32.eq
                    i32.or
                    if  ;; label = @9
                      local.get 0
                      local.get 3
                      call $fn_465
                      i32.const 21
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                      local.set 3
                    end
                    global.get 1
                    i32.eqz
                    if  ;; label = @9
                      local.get 3
                      i32.eqz
                      local.tee 3
                      br_if 2 (;@7;)
                    end
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    i32.const -1
                    local.set 6
                    br 6 (;@2;)
                  end
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 6
                  i32.const 1
                  i32.add
                  local.set 6
                  br 2 (;@5;)
                end
              end
            end
            global.get 1
            i32.eqz
            local.get 5
            i32.const 22
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const -126
              call $fn_44
              i32.const 22
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
              local.set 6
            end
            global.get 1
            i32.eqz
            br_if 2 (;@2;)
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 0
            i32.load offset=52
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 23
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 1
            i32.const 36
            call $fn_21
            i32.const 23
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
            i32.load offset=52
            i32.const 256
            i32.add
            local.set 2
            local.get 6
            i32.const 1
            i32.sub
            i32.const 65535
            i32.and
            local.set 1
          end
          global.get 1
          i32.eqz
          local.get 5
          i32.const 24
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 2
            local.get 1
            call $via_QTS_bjson_encode_27
            i32.const 24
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
        i32.const 25
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          call $fn_24
          i32.const 25
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 6
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 7
        i32.const 32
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
    i32.store offset=12
    local.get 4
    local.get 6
    i32.store offset=16
    local.get 4
    local.get 12
    i64.store offset=20 align=4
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
    local.get 13
    i64.store offset=40 align=4
    local.get 4
    local.get 10
    i32.store offset=48
    local.get 4
    local.get 14
    i64.store offset=52 align=4
    local.get 4
    local.get 11
    i32.store offset=60
    global.get 2
    global.get 2
    i32.load
    i32.const -64
    i32.sub
    i32.store
    i32.const 0)
  ;; Function 857
  (func $fn_857 (type 3) (param i32 i32) (result i32)
    (local i32 i32)
    loop  ;; label = @1
      block  ;; label = @2
        local.get 0
        if (result i32)  ;; label = @3
          local.get 0
          i32.load8_u offset=106
          i32.const 1
          i32.and
          br_if 1 (;@2;)
          local.get 0
          i32.load offset=204
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i32.const 4
          i32.add
          local.set 1
          loop  ;; label = @4
            local.get 1
            i32.load
            local.tee 1
            i32.const 0
            i32.lt_s
            br_if 2 (;@2;)
            local.get 0
            i32.load offset=112
            local.get 1
            i32.const 20
            i32.mul
            i32.add
            local.tee 3
            i32.const 8
            i32.add
            local.set 1
            local.get 3
            i32.load
            i32.const 88
            i32.ne
            br_if 0 (;@4;)
          end
          i32.const 1
        else
          i32.const 0
        end
        return
      end
      local.get 0
      i32.load offset=12
      local.set 1
      local.get 0
      i32.load offset=4
      local.set 0
      br 0 (;@1;)
    end
    unreachable)
  ;; Function 858
  (func $fn_858 (type 0) (param i32 i32)
    (local i32 i32 i32 i32)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 0
        i32.load offset=52
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 2
        i32.const 38
        call $fn_21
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
        i32.load offset=52
        i32.const 256
        i32.add
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 2
        i32.const 0
        call $via_QTS_bjson_encode_27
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
        local.get 0
        i32.load offset=52
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 2
        i32.const 1
        call $fn_21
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
        local.get 0
        i32.load offset=52
        i32.const 256
        i32.add
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 3
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 2
        i32.const 0
        call $via_QTS_bjson_encode_32
        i32.const 3
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        call $fn_59
        i32.const 4
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 2
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 5
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 2
        call $fn_37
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
        local.get 0
        i32.load offset=52
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 6
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 5
        i32.const 126
        call $fn_21
        i32.const 6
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
        i32.load offset=52
        i32.const 256
        i32.add
        local.set 5
        local.get 1
        i32.const 2
        i32.add
        i32.const 255
        i32.and
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 7
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 5
        local.get 1
        call $fn_22
        i32.const 7
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 8
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 105
        i32.const -1
        call $fn_36
        i32.const 8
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
        local.get 0
        i32.load offset=52
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 9
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 5
        i32.const 78
        call $fn_21
        i32.const 9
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
        i32.load offset=52
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 10
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 5
        i32.const 141
        call $fn_21
        i32.const 10
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 11
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 106
        local.get 2
        call $fn_36
        drop
        i32.const 11
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 12
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_37
        i32.const 12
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
        i32.load offset=52
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 13
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 1
        i32.const 14
        call $fn_21
        i32.const 13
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
        i32.load offset=52
        local.set 0
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 14
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        i32.const 14
        call $fn_21
        i32.const 14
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
    i32.store offset=4
    local.get 4
    local.get 2
    i32.store offset=8
    local.get 4
    local.get 5
    i32.store offset=12
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
  ;; Function 859
  (func $fn_859 (type 3) (param i32 i32) (result i32)
    (local i32)
    local.get 1
    local.get 0
    local.get 0
    local.get 1
    i32.gt_u
    local.tee 2
    select
    i32.const 10
    local.get 0
    local.get 1
    i32.sub
    local.get 1
    local.get 0
    i32.sub
    local.get 2
    select
    call $fn_239
    i32.const 0
    i32.ne)
  ;; Function 860
  (func $fn_860 (type 4) (param i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64 i64)
    global.get 1
    i32.const 2
    i32.eq
    if  ;; label = @1
      global.get 2
      global.get 2
      i32.load
      i32.const 52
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
      local.set 8
      local.get 3
      i32.load offset=28
      local.set 9
      local.get 3
      i64.load offset=32 align=4
      local.set 11
      local.get 3
      i64.load offset=40 align=4
      local.set 12
      local.get 3
      i32.load offset=48
      local.set 10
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
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const -64
        i32.add
        local.tee 4
        global.set 0
        i32.const -1
        local.set 10
        local.get 4
        i32.const 40
        i32.add
        local.set 8
        local.get 0
        i32.load offset=44
        local.set 2
        local.get 0
        i32.load
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 1
        local.get 8
        i32.const 32
        call $fn_68
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 1
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          br_if 1 (;@2;)
          local.get 4
          i32.const 16
          i32.add
          local.set 8
          local.get 0
          i32.load
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 1
          local.get 8
          i32.const 1
          call $fn_68
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            br_if 1 (;@3;)
            local.get 2
            i32.const 1
            i32.add
            local.set 2
          end
          block  ;; label = @4
            block  ;; label = @5
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 2
                  local.set 9
                  local.get 2
                  local.get 0
                  i32.load offset=48
                  i32.ge_u
                  local.tee 1
                  br_if 3 (;@4;)
                  local.get 6
                  local.set 8
                  i32.const 1
                  local.set 6
                  local.get 2
                  i32.load8_u
                  local.tee 5
                  i32.const 91
                  i32.sub
                  local.set 1
                  local.get 2
                  i32.const 1
                  i32.add
                  local.set 2
                end
                block  ;; label = @7
                  block  ;; label = @8
                    block  ;; label = @9
                      block  ;; label = @10
                        block  ;; label = @11
                          block  ;; label = @12
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 1
                                    br_table 8 (;@8;) 2 (;@14;) 1 (;@15;) 0 (;@16;)
                                  end
                                  local.get 5
                                  i32.const 47
                                  i32.ne
                                  if  ;; label = @16
                                    local.get 2
                                    local.set 1
                                    local.get 5
                                    i32.const 10
                                    i32.sub
                                    local.tee 6
                                    br_table 5 (;@11;) 4 (;@12;) 4 (;@12;) 5 (;@11;) 4 (;@12;)
                                  end
                                  local.get 8
                                  i32.eqz
                                  local.tee 1
                                  br_if 8 (;@7;)
                                  i32.const 47
                                  local.set 5
                                  br 7 (;@8;)
                                end
                                i32.const 93
                                local.set 5
                                i32.const 0
                                local.set 6
                                br 6 (;@8;)
                              end
                              local.get 4
                              i32.const 40
                              i32.add
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            local.get 7
                            i32.const 2
                            i32.eq
                            i32.or
                            if  ;; label = @13
                              local.get 1
                              i32.const 92
                              call $fn_54
                              i32.const 2
                              global.get 1
                              i32.const 1
                              i32.eq
                              br_if 12 (;@1;)
                              drop
                              local.set 1
                            end
                            global.get 1
                            i32.eqz
                            if  ;; label = @13
                              local.get 1
                              br_if 10 (;@3;)
                              local.get 9
                              i32.const 2
                              i32.add
                              local.set 1
                              block  ;; label = @14
                                block  ;; label = @15
                                  block  ;; label = @16
                                    local.get 9
                                    i32.load8_u offset=1
                                    local.tee 5
                                    if  ;; label = @17
                                      local.get 5
                                      i32.const 10
                                      i32.sub
                                      local.tee 6
                                      br_table 6 (;@11;) 1 (;@16;) 1 (;@16;) 6 (;@11;) 1 (;@16;)
                                    end
                                    local.get 0
                                    i32.load offset=48
                                    local.get 1
                                    i32.le_u
                                    local.tee 2
                                    br_if 12 (;@4;)
                                    i32.const 0
                                    local.set 5
                                    br 1 (;@15;)
                                  end
                                  local.get 5
                                  i32.extend8_s
                                  i32.const 0
                                  i32.lt_s
                                  br_if 1 (;@14;)
                                end
                                local.get 8
                                local.set 6
                                local.get 1
                                local.set 2
                                br 6 (;@8;)
                              end
                              local.get 2
                              i32.const 6
                              local.get 4
                              i32.const 12
                              i32.add
                              call $fn_78
                              local.set 5
                              local.get 1
                              local.get 4
                              i32.load offset=12
                              local.get 5
                              i32.const 1114111
                              i32.gt_u
                              local.tee 1
                              select
                              local.set 2
                              i32.const 7
                              i32.const 6
                              i32.const 0
                              local.get 5
                              i32.const 2097150
                              i32.and
                              i32.const 8232
                              i32.eq
                              select
                              local.get 1
                              select
                              local.tee 6
                              i32.eqz
                              local.tee 1
                              br_if 4 (;@9;)
                              local.get 2
                              local.set 1
                              local.get 6
                              i32.const 7
                              i32.sub
                              local.tee 6
                              br_if 2 (;@11;)
                              br 8 (;@5;)
                            end
                          end
                          global.get 1
                          i32.eqz
                          if  ;; label = @12
                            local.get 5
                            i32.extend8_s
                            i32.const 0
                            i32.ge_s
                            local.tee 6
                            br_if 3 (;@9;)
                            local.get 9
                            i32.const 6
                            local.get 4
                            i32.const 8
                            i32.add
                            call $fn_78
                            local.tee 5
                            i32.const 1114112
                            i32.ge_u
                            local.tee 6
                            br_if 7 (;@5;)
                            local.get 5
                            i32.const 2097150
                            i32.and
                            i32.const 8232
                            i32.ne
                            local.tee 2
                            br_if 2 (;@10;)
                          end
                        end
                        local.get 2
                        local.get 1
                        i32.const 1
                        i32.sub
                        global.get 1
                        select
                        local.set 2
                        global.get 1
                        i32.eqz
                        local.get 7
                        i32.const 3
                        i32.eq
                        i32.or
                        if  ;; label = @11
                          local.get 0
                          local.get 2
                          i32.const 10454
                          i32.const 0
                          call $via_QTS_Dump_123
                          i32.const 3
                          global.get 1
                          i32.const 1
                          i32.eq
                          br_if 10 (;@1;)
                          drop
                        end
                        global.get 1
                        i32.eqz
                        br_if 7 (;@3;)
                      end
                      global.get 1
                      i32.eqz
                      if  ;; label = @10
                        local.get 4
                        i32.load offset=8
                        local.set 2
                      end
                    end
                    local.get 6
                    local.get 8
                    global.get 1
                    select
                    local.set 6
                  end
                  local.get 1
                  local.get 4
                  i32.const 40
                  i32.add
                  global.get 1
                  select
                  local.set 1
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 4
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 1
                    local.get 5
                    call $via_QTS_Dump_172
                    i32.const 4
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
                    local.get 1
                    i32.eqz
                    local.tee 1
                    br_if 2 (;@6;)
                    br 5 (;@3;)
                  end
                end
              end
              loop  ;; label = @6
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 4
                  local.get 2
                  i32.const 1
                  i32.add
                  local.tee 1
                  i32.store offset=12
                  block  ;; label = @8
                    local.get 2
                    i32.load8_s
                    local.tee 5
                    i32.const 0
                    i32.ge_s
                    local.tee 6
                    br_if 0 (;@8;)
                    local.get 2
                    i32.const 6
                    local.get 4
                    i32.const 12
                    i32.add
                    call $fn_78
                    local.tee 5
                    i32.const 1114112
                    i32.lt_u
                    local.tee 6
                    br_if 0 (;@8;)
                    local.get 1
                    local.set 2
                    br 3 (;@5;)
                  end
                  local.get 5
                  call $via_QTS_Eval_379
                  local.set 1
                end
                local.get 1
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 4
                  i32.const 16
                  i32.add
                  global.get 1
                  select
                  local.set 2
                  global.get 1
                  i32.eqz
                  local.get 7
                  i32.const 5
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 2
                    local.get 5
                    call $via_QTS_Dump_172
                    i32.const 5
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
                    local.get 2
                    br_if 5 (;@3;)
                    local.get 4
                    i32.load offset=12
                    local.set 2
                    br 2 (;@6;)
                  end
                end
              end
              local.get 1
              local.get 4
              i32.const 40
              i32.add
              global.get 1
              select
              local.set 1
              global.get 1
              i32.eqz
              local.get 7
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                call $fn_61
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 11
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 4
                i32.const 16
                i32.add
                local.set 6
                local.get 11
                i64.const 25769803776
                i64.ne
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 7
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 6
                call $fn_61
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 12
              end
              local.get 1
              local.get 12
              i64.const 25769803776
              i64.ne
              local.get 1
              i32.and
              i32.eqz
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
                if  ;; label = @7
                  local.get 0
                  i32.load
                  local.set 2
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 8
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 2
                  local.get 11
                  call $fn_20
                  i32.const 8
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 0
                  i32.load
                  local.set 0
                end
                global.get 1
                i32.eqz
                local.get 7
                i32.const 9
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 12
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
                br_if 4 (;@2;)
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 0
                local.get 2
                i32.store offset=44
                local.get 0
                local.get 12
                i64.store offset=24
                local.get 0
                local.get 11
                i64.store offset=16
                local.get 0
                i32.const -124
                i32.store offset=8
                i32.const 0
                local.set 10
                br 4 (;@2;)
              end
            end
            local.get 2
            local.get 2
            i32.const 1
            i32.sub
            global.get 1
            select
            local.set 2
            global.get 1
            i32.eqz
            local.get 7
            i32.const 10
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 2
              i32.const 16622
              i32.const 0
              call $via_QTS_Dump_123
              i32.const 10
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
          local.get 7
          i32.const 11
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 10491
            i32.const 0
            call $via_QTS_Dump_28
            i32.const 11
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
          i32.load offset=40
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 2
          local.get 4
          i32.load offset=44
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
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 0
          call_indirect (type 0)
          i32.const 12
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
          i32.load offset=16
          i32.load offset=16
          local.tee 0
          i32.const 16
          i32.add
          local.set 2
          local.get 4
          i32.load offset=20
          local.set 1
          local.get 0
          i32.load offset=4
          local.set 0
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 13
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 2
          local.get 1
          local.get 0
          call_indirect (type 0)
          i32.const 13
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
        local.get 4
        i32.const -64
        i32.sub
        global.set 0
        local.get 10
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
    local.get 8
    i32.store offset=24
    local.get 3
    local.get 9
    i32.store offset=28
    local.get 3
    local.get 11
    i64.store offset=32 align=4
    local.get 3
    local.get 12
    i64.store offset=40 align=4
    local.get 3
    local.get 10
    i32.store offset=48
    global.get 2
    global.get 2
    i32.load
    i32.const 52
    i32.add
    i32.store
    i32.const 0)
  ;; Function 861
  ;; Direct call path from QTS_RuntimeDumpMemoryUsage
  ;; Direct callers in the API: QTS_RuntimeDumpMemoryUsage
  (func $via_QTS_RuntimeDumpMemoryUsage_861 (type 0) (param i32 i32)
    (local i32 i32 i32)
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
        global.get 0
        i32.const 16
        i32.sub
        local.tee 1
        global.set 0
        local.get 1
        i32.const 10
        i32.store8 offset=15
        local.get 0
        i32.load offset=16
        local.set 2
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          block  ;; label = @4
            local.get 2
            if (result i32)  ;; label = @5
              local.get 2
            else
              local.get 0
              call $fn_466
              br_if 3 (;@2;)
              local.get 0
              i32.load offset=16
            end
            local.get 0
            i32.load offset=20
            local.tee 2
            i32.eq
            br_if 0 (;@4;)
            local.get 0
            i32.load offset=80
            i32.const 10
            i32.eq
            br_if 0 (;@4;)
            local.get 0
            local.get 2
            i32.const 1
            i32.add
            i32.store offset=20
            local.get 2
            i32.const 10
            i32.store8
            br 2 (;@2;)
          end
          local.get 1
          i32.const 15
          i32.add
          local.set 2
          local.get 0
          i32.load offset=36
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 3
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 2
          i32.const 1
          local.get 4
          call_indirect (type 1)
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
          i32.const 1
          i32.ne
          br_if 1 (;@2;)
          local.get 1
          i32.load8_u offset=15
          drop
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
        i32.const 16
        i32.add
        global.set 0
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
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store)
