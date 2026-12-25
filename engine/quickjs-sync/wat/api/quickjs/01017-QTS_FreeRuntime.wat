  ;; Function 1017
  ;; Exports: L = QTS_FreeRuntime
  (func $QTS_FreeRuntime (type 9) (param $runtime i32)
    local.get $runtime
    i32.load offset=248
    call $free
    local.get $runtime
    call $fn_656)
