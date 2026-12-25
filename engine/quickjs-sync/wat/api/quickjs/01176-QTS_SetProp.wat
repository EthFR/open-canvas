  ;; Function 1176
  ;; Exports: ja = QTS_SetProp
  (func $QTS_SetProp (type 19) (param i32 i32 i32 i32)
    (local i64)
    local.get 0
    local.get 2
    i64.load
    call $fn_49
    local.set 2
    local.get 3
    i64.load
    local.tee 4
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 4
      i32.wrap_i64
      local.tee 3
      local.get 3
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 1
    i64.load
    local.get 2
    local.get 4
    call $fn_752
    local.get 0
    local.get 2
    call $fn_25)
