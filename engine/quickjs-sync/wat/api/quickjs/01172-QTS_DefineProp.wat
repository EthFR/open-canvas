  ;; Function 1172
  ;; Exports: ka = QTS_DefineProp
  (func $QTS_DefineProp (type 104) (param i32 i32 i32 i32 i32 i32 i32 i32 i32)
    (local i64 i64)
    local.get 0
    local.get 2
    i64.load
    call $fn_49
    local.set 2
    local.get 0
    local.get 1
    i64.load
    local.get 2
    local.get 3
    i64.load
    local.get 4
    i64.load
    local.tee 9
    local.get 5
    i64.load
    local.tee 10
    i32.const 257
    i32.const 1
    local.get 8
    select
    i32.const 0
    local.get 6
    select
    i32.const 1028
    i32.const 4
    local.get 8
    select
    i32.const 0
    local.get 7
    select
    i32.or
    local.tee 1
    local.get 1
    i32.const 2048
    i32.or
    local.get 9
    i64.const -4294967296
    i64.and
    i64.const 12884901888
    i64.eq
    select
    local.tee 1
    local.get 1
    i32.const 4096
    i32.or
    local.get 10
    i64.const -4294967296
    i64.and
    i64.const 12884901888
    i64.eq
    select
    local.tee 1
    i32.const 8192
    i32.or
    local.get 1
    local.get 8
    select
    call $fn_120
    drop
    local.get 0
    local.get 2
    call $fn_25)
