  ;; Function 1135
  ;; Initial table slot: 51
  (func $fn_1135 (type 8) (param i32 i32 i32 i32) (result i32)
    local.get 0
    local.get 0
    i32.load offset=16
    local.get 0
    local.get 1
    local.get 2
    call $host_g
    local.tee 0
    call $fn_776
    local.get 0
    call $free)
  ;; Function 1136
  ;; Initial table slot: 50
  (func $fn_1136 (type 1) (param i32 i32 i32) (result i32)
    (local i32 i64)
    local.get 0
    i32.load offset=16
    local.get 0
    local.get 1
    call $host_h
    local.tee 2
    i32.eqz
    if  ;; label = @1
      i32.const 0
      return
    end
    local.get 0
    local.get 2
    local.get 2
    call $fn_65
    local.get 1
    i32.const 33
    call $via_QTS_Eval_556
    local.tee 4
    i64.const -4294967296
    i64.and
    i64.const 25769803776
    i64.ne
    if  ;; label = @1
      local.get 0
      local.get 4
      call $fn_19
      local.get 4
      i32.wrap_i64
      local.set 3
    end
    local.get 2
    call $free
    local.get 3)
