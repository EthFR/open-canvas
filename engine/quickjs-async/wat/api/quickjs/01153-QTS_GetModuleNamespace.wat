  ;; Function 1153
  ;; Exports: ra = QTS_GetModuleNamespace
  (func $QTS_GetModuleNamespace (type 3) (param i32 i32) (result i32)
    (local i32 i64 i64)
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
        local.set 2
      end
      block (result i64)  ;; label = @2
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 1
          i64.load
          local.tee 3
          i64.const -4294967296
          i64.and
          i64.const -12884901888
          i64.ne
          local.set 1
        end
        local.get 1
        global.get 1
        i32.const 2
        i32.eq
        i32.or
        if  ;; label = @3
          global.get 1
          i32.eqz
          local.get 2
          i32.eqz
          i32.or
          if  ;; label = @4
            local.get 0
            i32.const 15406
            i32.const 0
            call $fn_55
            i32.const 0
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
          end
          i64.const 25769803776
          global.get 1
          i32.eqz
          br_if 1 (;@2;)
          drop
        end
        local.get 1
        local.get 3
        i32.wrap_i64
        global.get 1
        select
        local.set 1
        global.get 1
        i32.eqz
        local.get 2
        i32.const 1
        i32.eq
        i32.or
        if (result i64)  ;; label = @3
          local.get 0
          local.get 1
          call $fn_257
          i32.const 1
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
        else
          local.get 3
        end
      end
      local.set 3
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 3
        call $fn_48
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
    i64.store offset=8 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 16
    i32.add
    i32.store
    i32.const 0)
