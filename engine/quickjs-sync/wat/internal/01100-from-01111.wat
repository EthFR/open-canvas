  ;; Function 1111
  ;; Initial table slot: 47
  (func $fn_1111 (type 1) (param i32 i32 i32) (result i32)
    (local i64 i64)
    local.get 2
    local.get 0
    i32.load
    call $fn_51
    local.set 3
    i32.const 0
    local.set 0
    local.get 3
    i64.const 25769803776
    i64.eq
    local.get 2
    local.get 1
    i32.load
    call $fn_51
    local.tee 4
    i64.const 25769803776
    i64.eq
    i32.or
    i32.eqz
    if  ;; label = @1
      local.get 3
      i32.wrap_i64
      local.get 4
      i32.wrap_i64
      call $fn_516
      local.set 0
    end
    local.get 2
    local.get 3
    call $fn_19
    local.get 2
    local.get 4
    call $fn_19
    local.get 0)
