  ;; Function 1200
  ;; Initial table slot: 86
  (func $fn_1200 (type 6) (param i32 i32 i32)
    (local i64 i64)
    local.get 0
    i64.load
    local.set 3
    local.get 0
    local.get 1
    i64.load
    i64.store
    local.get 0
    i64.load offset=8
    local.set 4
    local.get 0
    local.get 1
    i64.load offset=8
    i64.store offset=8
    local.get 1
    local.get 4
    i64.store offset=8
    local.get 1
    local.get 3
    i64.store)
  ;; Function 1201
  ;; Initial table slot: 84
  (func $fn_1201 (type 1) (param i32 i32 i32) (result i32)
    local.get 1
    local.get 2
    call $fn_775)
