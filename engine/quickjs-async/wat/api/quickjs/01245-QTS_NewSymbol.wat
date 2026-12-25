  ;; Function 1245
  ;; Exports: da = QTS_NewSymbol
  (func $QTS_NewSymbol (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i32 i32 i64 i64 i64 i64 i64)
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
      local.tee 4
      i32.load
      local.set 0
      local.get 4
      i32.load offset=8
      local.set 2
      local.get 4
      i64.load offset=12 align=4
      local.set 7
      local.get 4
      i32.load offset=20
      local.set 5
      local.get 4
      i64.load offset=24 align=4
      local.set 9
      local.get 4
      i64.load offset=32 align=4
      local.set 10
      local.get 4
      i64.load offset=40 align=4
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
        local.set 3
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        global.get 0
        i32.const 16
        i32.sub
        local.tee 5
        global.set 0
        local.get 0
        i64.load offset=208
        local.tee 7
        i64.const -38654705664
        i64.ge_u
        if  ;; label = @3
          local.get 7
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
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.eqz
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 7
        i32.const 12080
        call $fn_296
        i32.const 0
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
        local.set 9
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 1
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 7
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
      local.get 3
      i32.const 2
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 1
        call $fn_298
        i32.const 2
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
        local.get 5
        local.get 7
        i64.store offset=8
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
          local.get 3
          i32.const 3
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 9
            i32.const 9026
            call $fn_296
            i32.const 3
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 7
          end
          local.get 1
          local.get 5
          i32.const 8
          i32.add
          global.get 1
          select
          local.set 1
          global.get 1
          i32.eqz
          local.get 3
          i32.const 4
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 7
            local.get 9
            i32.const 1
            local.get 1
            call $fn_29
            i32.const 4
            global.get 1
            i32.const 1
            i32.eq
            br_if 3 (;@1;)
            drop
            local.set 10
          end
          global.get 1
          i32.eqz
          if  ;; label = @4
            local.get 5
            i64.load offset=8
            local.set 11
          end
          global.get 1
          i32.eqz
          local.get 3
          i32.const 5
          i32.eq
          i32.or
          if  ;; label = @4
            local.get 0
            local.get 11
            call $fn_20
            i32.const 5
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
        local.get 5
        i32.const 8
        i32.add
        global.get 1
        select
        local.set 1
        global.get 1
        i32.eqz
        local.get 3
        i32.const 6
        i32.eq
        i32.or
        if  ;; label = @3
          local.get 0
          local.get 9
          i64.const 12884901888
          i32.const 1
          local.get 1
          call $fn_29
          i32.const 6
          global.get 1
          i32.const 1
          i32.eq
          br_if 2 (;@1;)
          drop
          local.set 10
        end
        global.get 1
        i32.eqz
        if  ;; label = @3
          local.get 5
          i64.load offset=8
          local.set 7
        end
      end
      global.get 1
      i32.eqz
      local.get 3
      i32.const 7
      i32.eq
      i32.or
      if  ;; label = @2
        local.get 0
        local.get 7
        call $fn_20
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
        local.get 9
        call $fn_20
        i32.const 8
        global.get 1
        i32.const 1
        i32.eq
        br_if 1 (;@1;)
        drop
      end
      global.get 1
      i32.eqz
      if  ;; label = @2
        local.get 10
        call $fn_48
        local.get 5
        i32.const 16
        i32.add
        global.set 0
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
    local.get 7
    i64.store offset=12 align=4
    local.get 3
    local.get 5
    i32.store offset=20
    local.get 3
    local.get 9
    i64.store offset=24 align=4
    local.get 3
    local.get 10
    i64.store offset=32 align=4
    local.get 3
    local.get 11
    i64.store offset=40 align=4
    global.get 2
    global.get 2
    i32.load
    i32.const 48
    i32.add
    i32.store
    i32.const 0)
