  ;; Function 866
  ;; Exports: R = QTS_FreeVoidPointer
  (func $QTS_FreeVoidPointer (type 0) (param i32 i32)
    local.get 0
    i32.load offset=16
    local.tee 0
    i32.const 16
    i32.add
    local.get 1
    local.get 0
    i32.load offset=4
    call_indirect (type 0))
