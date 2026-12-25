  ;; Function 1206
  ;; Exports: ea = QTS_IsGlobalSymbol
  (func $QTS_IsGlobalSymbol (type 3) (param i32 i32) (result i32)
    (local i64)
    local.get 0
    local.get 0
    local.get 1
    call $fn_825
    local.tee 2
    call $fn_19
    local.get 2
    i64.const -4294967296
    i64.and
    i64.const 12884901888
    i64.ne)
