  ;; Function 1197
  ;; Exports: ma = QTS_GetOwnPropertyNames
  (func $QTS_GetOwnPropertyNames (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i32 i64 i64)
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
      i32.load offset=20
      local.set 6
      local.get 5
      i32.load offset=24
      local.set 7
      local.get 5
      i64.load offset=28 align=4
      local.set 17
      local.get 5
      i32.load offset=36
      local.set 9
      local.get 5
      i32.load offset=40
      local.set 10
      local.get 5
      i32.load offset=44
      local.set 11
      local.get 5
      i32.load offset=48
      local.set 12
      local.get 5
      i32.load offset=52
      local.set 13
      local.get 5
      i32.load offset=56
      local.set 14
      local.get 5
      i32.load offset=60
      local.set 15
      local.get 5
      i32.load offset=64
      local.set 16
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
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        local.tee 7
        i32.const 16
        i32.sub
        local.tee 10
        global.set 0
        local.get 3
        i64.load
        local.tee 17
        i64.const -4294967297
        i64.le_u
        local.set 3
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            local.get 3
            global.get 1
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              global.get 1
              i32.eqz
              local.get 8
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                call $fn_38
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
              local.get 10
              i32.const 8
              i32.add
              local.set 6
              local.get 17
              i32.wrap_i64
              local.set 9
              local.get 4
              i32.const 192
              i32.and
              local.tee 7
              i32.const 64
              i32.eq
              local.get 4
              i32.or
              local.set 12
              local.get 10
              i32.const 12
              i32.add
              local.set 3
            end
            global.get 1
            i32.eqz
            local.get 8
            i32.const 1
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 0
              local.get 3
              local.get 6
              local.get 9
              local.get 12
              call $fn_120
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
              local.get 10
              i32.load offset=12
              local.set 9
              local.get 3
              i32.const 0
              i32.ge_s
              local.tee 3
              br_if 2 (;@3;)
              local.get 9
              i32.eqz
              local.tee 1
              br_if 1 (;@4;)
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
            local.get 8
            i32.const 2
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 2
              local.get 9
              local.get 1
              call_indirect (type 0)
              i32.const 2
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
            local.get 0
            i32.load offset=16
            local.tee 0
            i64.load offset=136
            local.get 0
            i64.const 17179869184
            i64.store offset=136
            call $fn_48
            local.set 3
            br 2 (;@2;)
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 10
          i32.load offset=8
          local.tee 12
          i32.const 3
          i32.shl
          call $malloc
          i32.store
          local.get 7
          i32.const 64
          i32.ne
          local.set 15
          local.get 4
          i32.const 129
          i32.and
          i32.const 129
          i32.ne
          local.set 16
          i32.const 0
          local.set 7
          i32.const 0
          local.set 3
        end
        loop  ;; label = @3
          local.get 13
          local.get 6
          local.get 3
          local.get 12
          i32.eq
          global.get 1
          select
          local.tee 6
          global.get 1
          select
          local.tee 13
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
            local.get 8
            i32.const 3
            i32.eq
            i32.or
            if  ;; label = @5
              local.get 1
              local.get 9
              local.get 0
              call_indirect (type 0)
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
              local.get 2
              local.get 7
              i32.store
              i32.const 0
            end
            local.set 3
          end
          local.get 13
          i32.eqz
          global.get 1
          i32.const 2
          i32.eq
          i32.or
          if  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 9
              local.get 3
              i32.const 3
              i32.shl
              i32.add
              i32.load offset=4
              local.tee 6
              i32.const 0
              i32.lt_s
              local.set 11
            end
            block  ;; label = @5
              local.get 11
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                block  ;; label = @7
                  local.get 14
                  local.get 15
                  global.get 1
                  select
                  local.tee 14
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 16
                    global.get 1
                    i32.eqz
                    i32.and
                    br_if 1 (;@7;)
                    global.get 1
                    i32.eqz
                    local.get 8
                    i32.const 4
                    i32.eq
                    i32.or
                    if (result i64)  ;; label = @9
                      local.get 0
                      local.get 6
                      call $fn_88
                      i32.const 4
                      global.get 1
                      i32.const 1
                      i32.eq
                      br_if 8 (;@1;)
                      drop
                    else
                      local.get 17
                    end
                    local.set 17
                  end
                  global.get 1
                  i32.eqz
                  local.get 14
                  i32.eqz
                  global.get 1
                  i32.const 2
                  i32.eq
                  i32.or
                  i32.and
                  if  ;; label = @8
                    local.get 6
                    i32.const 2147483647
                    i32.and
                    local.tee 11
                    i64.extend_i32_u
                    local.set 17
                  end
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 17
                    call $fn_48
                    local.set 11
                    local.get 1
                    i32.load
                    local.get 7
                    i32.const 2
                    i32.shl
                    i32.add
                    local.get 11
                    i32.store
                    local.get 7
                    i32.const 1
                    i32.add
                    local.set 7
                  end
                end
                global.get 1
                i32.eqz
                local.get 8
                i32.const 5
                i32.eq
                i32.or
                if  ;; label = @7
                  local.get 0
                  local.get 6
                  call $fn_26
                  i32.const 5
                  global.get 1
                  i32.const 1
                  i32.eq
                  br_if 6 (;@1;)
                  drop
                end
                global.get 1
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 6
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 6
                call $fn_88
                i32.const 6
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 17
              end
              global.get 1
              i32.eqz
              local.get 8
              i32.const 7
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 6
                call $fn_26
                i32.const 7
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 17
                i64.const 32
                i64.shr_u
                i64.const 4294967291
                i64.sub
                i64.const -2
                i64.ge_u
                local.set 6
              end
              local.get 6
              global.get 1
              i32.const 2
              i32.eq
              i32.or
              if  ;; label = @6
                block  ;; label = @7
                  global.get 1
                  i32.eqz
                  if  ;; label = @8
                    local.get 4
                    i32.const 1
                    i32.and
                    local.tee 6
                    br_if 1 (;@7;)
                  end
                  global.get 1
                  i32.eqz
                  local.get 8
                  i32.const 8
                  i32.eq
                  i32.or
                  if  ;; label = @8
                    local.get 0
                    local.get 17
                    call $fn_20
                    i32.const 8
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
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 17
                call $fn_48
                local.set 6
                local.get 1
                i32.load
                local.get 7
                i32.const 2
                i32.shl
                i32.add
                local.tee 11
                local.get 6
                i32.store
                local.get 7
                i32.const 1
                i32.add
                local.set 7
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.const 1
              i32.add
              local.set 3
              br 2 (;@3;)
            end
          end
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 10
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
    local.get 6
    i32.store offset=20
    local.get 5
    local.get 7
    i32.store offset=24
    local.get 5
    local.get 17
    i64.store offset=28 align=4
    local.get 5
    local.get 9
    i32.store offset=36
    local.get 5
    local.get 10
    i32.store offset=40
    local.get 5
    local.get 11
    i32.store offset=44
    local.get 5
    local.get 12
    i32.store offset=48
    local.get 5
    local.get 13
    i32.store offset=52
    local.get 5
    local.get 14
    i32.store offset=56
    local.get 5
    local.get 15
    i32.store offset=60
    local.get 5
    local.get 16
    i32.store offset=64
    global.get 2
    global.get 2
    i32.load
    i32.const 68
    i32.add
    i32.store
    i32.const 0)
