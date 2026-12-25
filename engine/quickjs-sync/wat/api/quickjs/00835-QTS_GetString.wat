  ;; Function 835
  ;; Exports: $ = QTS_GetString
  ;; Direct callers in the API: QTS_Dump
  (func $QTS_GetString (type 3) (param i32 i32) (result i32)
    local.get 0
    local.get 1
    i64.load
    call $fn_206)
