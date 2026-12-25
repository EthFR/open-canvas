  ;; Function 1149
  ;; Exports: sa = QTS_GetLength
  (func $QTS_GetLength (type 1) (param i32 i32 i32) (result i32)
    (local i64 i32 i32)
    i32.const -1
    local.set 4
    block  ;; label = @1
      local.get 2
      i64.load
      local.tee 3
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      i32.const 88760
      i32.load
      local.tee 5
      i32.eqz
      if  ;; label = @2
        i32.const 88760
        local.get 0
        i32.const 12974
        call $fn_139
        local.tee 5
        i32.store
        local.get 2
        i64.load
        local.set 3
      end
      local.get 0
      local.get 3
      local.get 5
      local.get 3
      i32.const 0
      call $fn_24
      local.tee 3
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 1
      local.get 3
      call $fn_128
      local.set 4
      local.get 0
      local.get 3
      call $fn_19
    end
    local.get 4)
