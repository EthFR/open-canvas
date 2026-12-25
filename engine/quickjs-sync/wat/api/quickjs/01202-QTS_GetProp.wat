  ;; Function 1202
  ;; Exports: ha = QTS_GetProp
  (func $QTS_GetProp (type 1) (param i32 i32 i32) (result i32)
    (local i64)
    local.get 0
    local.get 2
    i64.load
    call $fn_49
    local.set 2
    local.get 0
    local.get 1
    i64.load
    local.tee 3
    local.get 2
    local.get 3
    i32.const 0
    call $fn_24
    local.get 0
    local.get 2
    call $fn_25
    call $fn_47)
