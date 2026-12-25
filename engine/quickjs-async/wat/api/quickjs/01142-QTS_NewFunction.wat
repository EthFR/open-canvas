  ;; Function 1142
  ;; Exports: Ea = QTS_NewFunction
  (func $QTS_NewFunction (type 16) (param i32 i32 i32 i32 i32) (result i32)
    (local i32 i32 i64 i64 i64 i64)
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
      local.set 7
      local.get 5
      i64.load offset=28 align=4
      local.set 8
      local.get 5
      i64.load offset=36 align=4
      local.set 10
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
        i32.const 16
        i32.sub
        local.tee 2
        global.set 0
      end
      global.get 1
      i32.eqz
      local.get 6
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 4
        call $fn_674
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 7
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 2
        local.get 7
        i64.store offset=8
        i64.const 25769803776
        local.set 10
        local.get 7
        i64.const 25769803776
        i64.eq
        local.set 4
      end
      block  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 4
          br_if 1 (;@2;)
          local.get 2
          i32.const 8
          i32.add
          local.set 4
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          i32.const 48
          i32.const 0
          i32.const 0
          i32.const 1
          local.get 4
          call $fn_112
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 8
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
          call $fn_20
          i32.const 2
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        end
        local.get 4
        local.get 8
        i64.const 25769803776
        i64.eq
        global.get 1
        select
        local.set 4
        block  ;; label = @3
          block  ;; label = @4
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 4
              br_if 1 (;@4;)
              local.get 1
              i32.eqz
              local.set 4
            end
            block  ;; label = @5
              global.get 1
              i32.eqz
              if  ;; label = @6
                local.get 4
                br_if 1 (;@5;)
                local.get 1
                i32.load8_u
                i32.eqz
                br_if 1 (;@5;)
              end
              global.get 1
              i32.eqz
              local.get 6
              i32.const 3
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 1
                call $fn_298
                i32.const 3
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 7
              end
              global.get 1
              i32.eqz
              local.get 7
              i64.const 25769803776
              i64.eq
              i32.and
              br_if 2 (;@3;)
              global.get 1
              i32.eqz
              local.get 6
              i32.const 4
              i32.eq
              i32.or
              if  ;; label = @6
                local.get 0
                local.get 8
                i32.const 15358
                local.get 7
                i32.const 1
                call $fn_553
                i32.const 4
                global.get 1
                i32.const 1
                i32.eq
                br_if 5 (;@1;)
                drop
                local.set 0
              end
            end
            global.get 1
            i32.eqz
            if  ;; label = @5
              local.get 3
              i32.eqz
              local.get 8
              i64.const -4294967296
              i64.lt_u
              i32.or
              local.tee 0
              br_if 1 (;@4;)
              local.get 8
              i32.wrap_i64
              local.tee 0
              i32.load16_u offset=4
              i32.const 4096
              i32.or
              local.set 1
              local.get 0
              local.get 1
              i32.store16 offset=4
            end
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 8
            local.set 10
            br 2 (;@2;)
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
          local.get 8
          call $fn_20
          i32.const 5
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
        local.get 10
        call $fn_48
        local.get 2
        i32.const 16
        i32.add
        global.set 0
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
    local.get 7
    i64.store offset=20 align=4
    local.get 5
    local.get 8
    i64.store offset=28 align=4
    local.get 5
    local.get 10
    i64.store offset=36 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 44
    i32.add
    i32.store
    i32.const 0)
