  ;; Function 1320
  ;; Exports: Z = QTS_GetFloat64
  (func $QTS_GetFloat64 (type 49) (param $context i32) (param $value i32) (result f64)
    (local i32 f64)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i64.const 9221120237041090560
    i64.store offset=8
    local.get $context
    local.get 2
    i32.const 8
    i32.add
    local.get $value
    i64.load
    call $fn_72
    drop
    local.get 2
    f64.load offset=8
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
