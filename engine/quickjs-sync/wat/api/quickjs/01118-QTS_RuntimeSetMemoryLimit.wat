  ;; Function 1118
  ;; Exports: y = QTS_RuntimeSetMemoryLimit
  (func $QTS_RuntimeSetMemoryLimit (type 0) (param $runtime i32) (param $limit i32)
    local.get $runtime
    local.get $limit
    i32.store offset=24)
