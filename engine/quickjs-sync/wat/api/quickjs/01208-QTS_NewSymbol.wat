  ;; Function 1208
  ;; Exports: ca = QTS_NewSymbol
  (func $QTS_NewSymbol (type 1) (param i32 i32 i32) (result i32)
    (local i32 i32 i64 i64 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    i64.load offset=208
    local.tee 5
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 5
      i32.wrap_i64
      local.tee 4
      local.get 4
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 5
    i32.const 12080
    call $fn_295
    local.set 6
    local.get 0
    local.get 5
    call $fn_19
    local.get 3
    local.get 0
    local.get 1
    call $fn_297
    i64.store offset=8
    block  ;; label = @1
      local.get 2
      if  ;; label = @2
        local.get 0
        local.get 0
        local.get 6
        i32.const 9026
        call $fn_295
        local.tee 5
        local.get 6
        i32.const 1
        local.get 3
        i32.const 8
        i32.add
        call $fn_28
        local.set 7
        local.get 0
        local.get 3
        i64.load offset=8
        call $fn_19
        br 1 (;@1;)
      end
      local.get 0
      local.get 6
      i64.const 12884901888
      i32.const 1
      local.get 3
      i32.const 8
      i32.add
      call $fn_28
      local.set 7
      local.get 3
      i64.load offset=8
      local.set 5
    end
    local.get 0
    local.get 5
    call $fn_19
    local.get 0
    local.get 6
    call $fn_19
    local.get 7
    call $fn_47
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
