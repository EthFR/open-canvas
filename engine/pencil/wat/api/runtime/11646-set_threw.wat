  ;; Function 11646
  ;; Public source: setThrew | match: exact
  ;; Exports: qk = set_threw
  (func $set_threw (type 2) (param i32 i32)
    i32.const 1871220
    i32.load
    i32.eqz
    if  ;; label = @1
      i32.const 1871224
      local.get 1
      i32.store
      i32.const 1871220
      local.get 0
      i32.store
    end)
