  ;; Function 1153
  ;; Exports: oa = QTS_Dump
  (func $QTS_Dump (type 3) (param i32 i32) (result i32)
    (local i64 i64 i32)
    block  ;; label = @1
      local.get 0
      local.get 1
      i64.load
      i64.const 12884901888
      i64.const 12884901888
      call $via_QTS_Dump_558
      local.tee 2
      i64.const -4294967296
      i64.and
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      call $fn_206
      local.set 4
      local.get 0
      local.get 2
      call $fn_19
      local.get 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      local.get 4
      local.get 4
      call $fn_65
      i32.const 21365
      call $via_QTS_Dump_780
      local.set 2
      local.get 0
      local.get 4
      call $fn_81
      local.get 2
      i64.const 25769803776
      i64.eq
      br_if 0 (;@1;)
      local.get 0
      local.get 2
      local.get 1
      i64.load
      i32.const 15358
      call $via_QTS_Dump_343
      local.get 0
      local.get 2
      local.get 1
      i64.load
      i32.const 15910
      call $via_QTS_Dump_343
      local.get 0
      local.get 2
      local.get 1
      i64.load
      i32.const 12697
      call $via_QTS_Dump_343
      local.get 0
      local.get 2
      local.get 1
      i64.load
      i32.const 15363
      call $via_QTS_Dump_343
      local.get 0
      local.get 2
      local.get 1
      i64.load
      i32.const 10191
      call $via_QTS_Dump_343
      local.get 0
      local.get 2
      i64.const 12884901888
      i64.const 12884901888
      call $via_QTS_Dump_558
      local.set 3
      local.get 0
      local.get 2
      call $fn_19
      local.get 0
      local.get 3
      call $fn_206
      local.get 0
      local.get 3
      call $fn_19
      return
    end
    local.get 0
    local.get 1
    call $QTS_GetString)
