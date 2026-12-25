  ;; Function 1146
  ;; Exports: va = QTS_NewPromiseCapability
  (func $QTS_NewPromiseCapability (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 2
    call $fn_287
    local.get 1
    local.get 2
    i64.load
    call $fn_47
    i32.store
    local.get 1
    local.get 2
    i64.load offset=8
    call $fn_47
    i32.store offset=4
    call $fn_47
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
