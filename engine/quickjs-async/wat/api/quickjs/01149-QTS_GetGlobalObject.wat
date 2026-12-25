  ;; Function 1149
  ;; Exports: va = QTS_GetGlobalObject
  (func $QTS_GetGlobalObject (type 4) (param i32) (result i32)
    (local i64)
    local.get 0
    i64.load offset=208
    local.tee 1
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 1
      i32.wrap_i64
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 1
    call $fn_48)
