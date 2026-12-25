  ;; Function 1150
  ;; Exports: ua = QTS_IsEqual
  (func $QTS_IsEqual (type 8) (param i32 i32 i32 i32) (result i32)
    (local i64 i64 i32 i32)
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
      local.tee 7
      i32.load
      local.set 0
      local.get 7
      i64.load offset=12 align=4
      local.set 5
      local.get 7
      i64.load offset=4 align=4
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
        local.get 2
        i64.load
        local.set 4
        local.get 1
        i64.load
        local.set 5
        local.get 3
        i32.const 1
        i32.sub
        local.set 1
      end
      block  ;; label = @2
        block  ;; label = @3
          global.get 1
          i32.eqz
          if  ;; label = @4
            block  ;; label = @5
              local.get 1
              br_table 0 (;@5;) 2 (;@3;) 3 (;@2;)
            end
          end
          global.get 1
          i32.eqz
          local.get 6
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 5
            local.get 4
            call $fn_70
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
            local.get 0
            return
          end
        end
        global.get 1
        i32.eqz
        local.get 6
        i32.const 1
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 5
          local.get 4
          call $via_QTS_IsEqual_554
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
          return
        end
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 5
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 5
          i32.wrap_i64
          local.tee 1
          i32.load
          i32.const 1
          i32.add
          local.set 2
          local.get 1
          local.get 2
          i32.store
        end
        local.get 4
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 4
          i32.wrap_i64
          local.tee 1
          i32.load
          i32.const 1
          i32.add
          local.set 2
          local.get 1
          local.get 2
          i32.store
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
        local.get 5
        local.get 4
        i32.const 0
        call $fn_163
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
    local.get 4
    i64.store offset=4 align=4
    local.get 1
    local.get 5
    i64.store offset=12 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 20
    i32.add
    i32.store
    i32.const 0)
