  ;; Function 867
  ;; Exports: Q = QTS_FreeValuePointerRuntime
  (func $QTS_FreeValuePointerRuntime (type 0) (param i32 i32)
    (local i32 i64)
    block  ;; label = @1
      local.get 1
      i64.load
      local.tee 3
      i64.const -38654705664
      i64.lt_u
      br_if 0 (;@1;)
      local.get 3
      i32.wrap_i64
      local.tee 2
      local.get 2
      i32.load
      local.tee 2
      i32.const 1
      i32.sub
      i32.store
      local.get 2
      i32.const 1
      i32.gt_s
      br_if 0 (;@1;)
      local.get 0
      local.get 3
      call $fn_463
    end
    local.get 1
    call $free)
