  ;; Function 1114
  ;; Initial table slot: 174
  (func $fn_1114 (type 27) (param i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64)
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
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i64.load offset=16 align=4
      local.set 8
      local.get 4
      i32.load offset=24
      local.set 6
      local.get 4
      i32.load offset=28
      local.set 7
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
        i32.load8_u offset=5
        local.set 1
      end
      block  ;; label = @2
        block  ;; label = @3
          block  ;; label = @4
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                block  ;; label = @7
                  local.get 1
                  br_table 4 (;@3;) 3 (;@4;) 3 (;@4;) 0 (;@7;) 2 (;@5;)
                end
                local.get 3
                i32.load offset=8
                local.set 1
              end
              global.get 1
              i32.eqz
              local.get 5
              i32.eqz
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_140
                i32.const 0
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 1
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 1
                i32.eqz
                local.tee 2
                if  ;; label = @7
                  i64.const 25769803776
                  return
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
                local.get 1
                call $fn_52
                i32.const 1
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 8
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
                call $fn_26
                i32.const 2
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
              end
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 8
                return
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 1
              i32.const 8
              i32.eq
              local.tee 1
              br_if 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            call $fn_47
            unreachable
          end
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 3
          i32.load offset=12
          local.set 1
          local.get 3
          i32.load
          local.set 2
          local.get 3
          i32.load8_u offset=8
          local.set 6
          local.get 3
          i32.load8_u offset=9
          local.set 7
          local.get 3
          i32.load16_s offset=6
          local.set 3
        end
        global.get 1
        i32.eqz
        local.get 5
        i32.const 3
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 1
          local.get 2
          local.get 6
          local.get 7
          local.get 3
          call $via_QTS_NewContext_403
          i32.const 3
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 8
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 8
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        i32.const 236
        i32.ne
        if (result i64)  ;; label = @3
          local.get 0
          i32.load offset=56
          i64.load offset=8
        else
          i64.const 8589934592
        end
        local.set 8
        local.get 3
        i32.load offset=12
        local.set 2
        local.get 3
        i32.load offset=8
        local.set 1
      end
      global.get 1
      i32.eqz
      local.get 5
      i32.const 4
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 8
        local.get 1
        local.get 2
        call $via_QTS_NewContext_147
        i32.const 4
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 8
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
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
    local.get 8
    i64.store offset=16 align=4
    local.get 4
    local.get 6
    i32.store offset=24
    local.get 4
    local.get 7
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1115
  ;; Initial table slot: 173
  (func $fn_1115 (type 27) (param i32 i32 i32 i32) (result i64)
    (local i32 i32 i32 i32 i64 i64)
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
      i32.load offset=8
      local.set 2
      local.get 4
      i32.load offset=12
      local.set 3
      local.get 4
      i32.load offset=16
      local.set 5
      local.get 4
      i64.load offset=20 align=4
      local.set 8
      local.get 4
      i32.load offset=28
      local.set 7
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
        global.get 0
        i32.const 16
        i32.sub
        local.tee 1
        global.set 0
        local.get 1
        i32.const 12
        i32.add
        local.set 7
        local.get 1
        i32.const 8
        i32.add
        local.set 5
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 5
        local.get 7
        local.get 3
        local.get 2
        call $fn_405
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 5
      end
      block  ;; label = @2
        local.get 5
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
            local.get 0
            local.get 5
            local.get 3
            local.get 2
            call $fn_404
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
            i64.const 25769803776
            local.set 8
            br 2 (;@2;)
          end
        end
        global.get 1
        if (result i32)  ;; label = @3
          local.get 3
        else
          local.get 1
          i32.load offset=12
          local.tee 2
          i32.load offset=12
          i32.const 129
          i32.eq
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
            i32.load offset=8
            i32.load offset=28
            local.get 2
            i32.load
            i32.const 4
            i32.shl
            i32.add
            i32.load offset=4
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
            local.get 2
            call $fn_257
            i32.const 2
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 8
          end
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 2
          i32.load offset=4
          local.tee 0
          if (result i32)  ;; label = @4
            local.get 0
          else
            local.get 1
            i32.load offset=8
            i32.load offset=88
            i32.load offset=36
            local.get 2
            i32.load
            i32.const 2
            i32.shl
            i32.add
            i32.load
          end
          i64.extend_i32_u
          i64.const -30064771072
          i64.or
          local.set 8
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 1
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
    local.get 8
    i64.store offset=20 align=4
    local.get 4
    local.get 7
    i32.store offset=28
    global.get 2
    global.get 2
    i32.load
    i32.const 32
    i32.add
    i32.store
    i64.const 0)
  ;; Function 1116
  ;; Initial table slot: 172
  (func $fn_1116 (type 27) (param i32 i32 i32 i32) (result i64)
    (local i64 i64 i64 i32)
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
      i64.load offset=12 align=4
      local.set 4
      local.get 3
      i64.load offset=20 align=4
      local.set 5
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
      local.get 7
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        call $fn_104
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 4
      end
      global.get 1
      i32.const 2
      i32.eq
      local.get 2
      local.get 4
      i64.const 25769803776
      i64.ne
      global.get 1
      select
      i32.or
      if  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          local.get 1
          i32.load
          i32.const 1
          i32.add
          i32.store
          local.get 1
          i64.extend_i32_u
          i64.const -4294967296
          i64.or
          local.set 5
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
          i32.const 64
          local.get 5
          i32.const 3
          call $fn_31
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 1
        end
        global.get 1
        i32.eqz
        local.get 1
        i32.const 0
        i32.ge_s
        i32.and
        if  ;; label = @3
          local.get 4
          return
        end
        global.get 1
        i32.eqz
        local.get 7
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 4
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
        i64.const 25769803776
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
    i64.store offset=12 align=4
    local.get 3
    local.get 5
    i64.store offset=20 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 28
    i32.add
    i32.store
    i64.const 0)
