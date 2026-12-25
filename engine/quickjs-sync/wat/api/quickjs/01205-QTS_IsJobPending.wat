  ;; Function 1205
  ;; Exports: fa = QTS_IsJobPending
  (func $QTS_IsJobPending (type 4) (param i32) (result i32)
    local.get 0
    i32.load offset=172
    local.get 0
    i32.const 168
    i32.add
    i32.ne)
