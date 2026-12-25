  ;; Function 1237
  ;; Exports: ba = QTS_GetArrayBufferLength
  (func $QTS_GetArrayBufferLength (type 3) (param i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 0
    local.get 2
    i32.const 12
    i32.add
    local.get 1
    i64.load
    call $fn_579
    drop
    local.get 2
    i32.load offset=12
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
