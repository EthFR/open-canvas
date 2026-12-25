  ;; Function 1130
  ;; Initial table slot: 44
  (func $fn_1130 (type 6) (param i32 i32 i32)
    local.get 0
    i32.const 16
    i32.add
    local.get 2
    local.get 0
    i32.load offset=4
    call_indirect (type 0))
  ;; Function 1131
  ;; Initial table slot: 52
  (func $fn_1131 (type 1) (param i32 i32 i32) (result i32)
    local.get 0
    i32.const 16
    i32.add
    local.get 1
    local.get 2
    local.get 0
    i32.load offset=8
    call_indirect (type 1))
