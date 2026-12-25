  ;; Function 1154
  ;; Exports: na = QTS_ResolveException
  (func $QTS_ResolveException (type 3) (param i32 i32) (result i32)
    (local i32 i64)
    local.get 1
    i64.load32_u offset=4
    i64.const 32
    i64.shl
    i64.const 25769803776
    i64.eq
    if (result i32)  ;; label = @1
      local.get 0
      i32.load offset=16
      local.tee 0
      i64.load offset=136
      local.get 0
      i64.const 17179869184
      i64.store offset=136
      call $fn_47
    else
      i32.const 0
    end)
