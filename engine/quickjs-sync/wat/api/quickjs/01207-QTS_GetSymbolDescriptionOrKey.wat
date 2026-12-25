  ;; Function 1207
  ;; Exports: da = QTS_GetSymbolDescriptionOrKey
  (func $QTS_GetSymbolDescriptionOrKey (type 3) (param i32 i32) (result i32)
    (local i64)
    local.get 0
    local.get 1
    call $fn_825
    local.tee 2
    i64.const -4294967296
    i64.and
    i64.const 12884901888
    i64.eq
    if  ;; label = @1
      local.get 0
      local.get 1
      i64.load
      i32.const 10745
      call $fn_295
      local.set 2
    end
    local.get 0
    local.get 2
    call $fn_206
    local.get 0
    local.get 2
    call $fn_19)
