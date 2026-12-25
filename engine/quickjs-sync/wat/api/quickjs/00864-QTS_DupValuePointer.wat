  ;; Function 864
  ;; Exports: T = QTS_DupValuePointer
  (func $QTS_DupValuePointer (type 3) (param i32 i32) (result i32)
    (local i64)
    local.get 1
    i64.load
    local.tee 2
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 2
      i32.wrap_i64
      local.tee 0
      local.get 0
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 2
    call $fn_47)
