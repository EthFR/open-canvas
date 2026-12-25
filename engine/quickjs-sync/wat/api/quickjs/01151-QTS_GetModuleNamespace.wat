  ;; Function 1151
  ;; Exports: qa = QTS_GetModuleNamespace
  (func $QTS_GetModuleNamespace (type 3) (param i32 i32) (result i32)
    (local i64)
    block (result i64)  ;; label = @1
      local.get 1
      i64.load
      local.tee 2
      i64.const -4294967296
      i64.and
      i64.const -12884901888
      i64.ne
      if  ;; label = @2
        local.get 0
        i32.const 15406
        i32.const 0
        call $fn_54
        i64.const 25769803776
        br 1 (;@1;)
      end
      local.get 0
      local.get 2
      i32.wrap_i64
      call $fn_256
    end
    call $fn_47)
