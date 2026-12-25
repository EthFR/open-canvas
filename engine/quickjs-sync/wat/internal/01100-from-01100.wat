  ;; Function 1100
  ;; Initial table slot: 60
  (func $fn_1100 (type 0) (param i32 i32)
    local.get 1
    local.get 1
    i32.load
    i32.const 1
    i32.add
    i32.store)
  ;; Function 1101
  ;; Initial table slot: 59
  (func $fn_1101 (type 22) (param i32 i32 i32) (result i64)
    local.get 0
    local.get 2
    i64.load
    i64.const 12884901888
    i32.const 1
    local.get 2
    i32.const 8
    i32.add
    call $fn_28)
