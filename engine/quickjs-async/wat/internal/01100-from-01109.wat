  ;; Function 1109
  ;; Initial table slot: 64
  (func $fn_1109 (type 22) (param i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i32 i64 i64 i64 i64)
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
      local.tee 3
      i32.load
      local.set 0
      local.get 3
      i32.load offset=8
      local.set 2
      local.get 3
      i64.load offset=12 align=4
      local.set 8
      local.get 3
      i32.load offset=20
      local.set 4
      local.get 3
      i32.load offset=24
      local.set 5
      local.get 3
      i64.load offset=28 align=4
      local.set 9
      local.get 3
      i64.load offset=36 align=4
      local.set 10
      local.get 3
      i32.load offset=44
      local.set 7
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
        global.get 0
        local.tee 5
        i32.const 16
        i32.sub
        local.tee 4
        global.set 0
        local.get 1
        i32.const 5
        i32.eq
        local.set 1
      end
      local.get 1
      global.get 1
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i64.load offset=16
          local.set 9
          local.get 2
          i64.load offset=24
          local.set 8
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.eqz
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          call $fn_275
          i32.const 0
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        block (result i32)  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              if (result i32)  ;; label = @6
                local.get 5
              else
                local.get 4
                local.get 2
                i64.load offset=32
                local.tee 8
                i64.store offset=8
                local.get 9
                i64.const -4294967296
                i64.and
                i64.const 12884901888
                i64.eq
              end
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 1
                global.get 1
                i32.const 2
                i32.eq
                i32.or
                if  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 8
                    i64.const -38654705664
                    i64.ge_u
                    local.tee 1
                    if  ;; label = @9
                      local.get 8
                      i32.wrap_i64
                      local.tee 1
                      i32.load
                      i32.const 1
                      i32.add
                      local.set 5
                      local.get 1
                      local.get 5
                      i32.store
                    end
                  end
                  global.get 1
                  i32.eqz
                  local.get 6
                  i32.const 1
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 8
                    call $fn_139
                    i32.const 1
                    global.get 1
                    i32.const 1
                    i32.eq
                    br_if 7 (;@1;)
                    drop
                  end
                  global.get 1
                  i32.eqz
                  br_if 3 (;@4;)
                end
                global.get 1
                i32.eqz
                if  ;; label = @7
                  local.get 8
                  i64.const -38654705664
                  i64.lt_u
                  local.tee 1
                  br_if 2 (;@5;)
                  local.get 8
                  i32.wrap_i64
                  local.tee 1
                  i32.load
                  i32.const 1
                  i32.add
                  local.set 5
                  local.get 1
                  local.get 5
                  i32.store
                  br 2 (;@5;)
                end
              end
              local.get 1
              local.get 4
              i32.const 8
              i32.add
              global.get 1
              select
              local.set 1
              global.get 1
              i32.eqz
              local.get 6
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 9
                i64.const 12884901888
                i32.const 1
                local.get 1
                call $fn_29
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 8
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              local.get 8
              i64.store
              i32.const 0
              local.tee 1
              local.get 8
              i64.const -4294967296
              i64.and
              i64.const 25769803776
              i64.ne
              br_if 2 (;@3;)
              drop
            end
          end
          global.get 1
          if (result i32)  ;; label = @4
            local.get 1
          else
            local.get 0
            i32.load offset=16
            local.tee 1
            i64.load offset=136
            local.set 8
            local.get 1
            i64.const 17179869184
            i64.store offset=136
            local.get 4
            local.get 8
            i64.store
            i32.const 1
          end
        end
        local.set 1
        global.get 1
        i32.eqz
        if  ;; label = @3
          i64.const 12884901888
          local.set 9
          local.get 2
          local.get 1
          i32.const 3
          i32.shl
          i32.add
          i64.load
          local.tee 10
          i64.const -4294967296
          i64.and
          i64.const 12884901888
          i64.ne
          local.set 1
        end
        global.get 1
        i32.const 2
        i32.eq
        local.get 7
        local.get 1
        global.get 1
        select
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
            local.get 10
            i64.const 12884901888
            i32.const 1
            local.get 4
            call $fn_29
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 9
          end
          global.get 1
          if (result i64)  ;; label = @4
            local.get 8
          else
            local.get 4
            i64.load
          end
          local.set 8
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 4
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 8
          call $fn_20
          i32.const 4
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
          global.set 0
          local.get 9
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        i32.const 21565
        i32.const 18527
        i32.const 52362
        i32.const 18692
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
    local.get 8
    i64.store offset=12 align=4
    local.get 3
    local.get 4
    i32.store offset=20
    local.get 3
    local.get 5
    i32.store offset=24
    local.get 3
    local.get 9
    i64.store offset=28 align=4
    local.get 3
    local.get 10
    i64.store offset=36 align=4
    local.get 3
    local.get 7
    i32.store offset=44
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1110
  ;; Initial table slot: 63
  (func $fn_1110 (type 15) (param i32 i64 i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32)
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
      local.set 8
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
        local.set 9
      end
      local.get 2
      i32.const 0
      global.get 1
      select
      local.set 2
      loop  ;; label = @2
        block  ;; label = @3
          i64.const 12884901888
          local.get 7
          local.get 4
          local.get 2
          i32.const 2
          i32.ne
          global.get 1
          select
          local.tee 4
          global.get 1
          select
          local.tee 7
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if (result i64)  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 5
              local.get 2
              i32.const 3
              i32.shl
              local.tee 4
              i32.add
              local.tee 8
              i64.load32_u offset=4
              i64.const 32
              i64.shl
              local.tee 1
              i64.const 12884901888
              i64.eq
              br_if 2 (;@3;)
            end
            global.get 1
            i32.eqz
            local.get 9
            i32.eqz
            i32.or
            if  ;; label = @5
              local.get 0
              i32.const 6290
              i32.const 0
              call $fn_23
              i32.const 0
              global.get 1
              i32.const 1
              i32.eq
              br_if 4 (;@1;)
              drop
            end
            local.get 1
            i64.const 25769803776
            global.get 1
            select
          else
            local.get 1
          end
          global.get 1
          i32.eqz
          local.get 7
          i32.eqz
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          i32.and
          select
          local.set 1
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 1
            return
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          local.get 4
          i32.add
          i64.load
          local.tee 1
          i64.const -38654705664
          i64.ge_u
          local.tee 4
          if  ;; label = @4
            local.get 1
            i32.wrap_i64
            local.tee 4
            i32.load
            i32.const 1
            i32.add
            local.set 6
            local.get 4
            local.get 6
            i32.store
          end
          local.get 8
          local.get 1
          i64.store
          local.get 2
          i32.const 1
          i32.add
          local.set 2
          br 1 (;@2;)
        end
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
    local.get 8
    i32.store offset=32
    global.get 2
    global.get 2
    i32.load
    i32.const 36
    i32.add
    i32.store
    i64.const 0)
