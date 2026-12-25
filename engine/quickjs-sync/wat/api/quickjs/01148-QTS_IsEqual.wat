  ;; Function 1148
  ;; Exports: ta = QTS_IsEqual
  (func $QTS_IsEqual (type 8) (param i32 i32 i32 i32) (result i32)
    (local i64 i64)
    local.get 2
    i64.load
    local.set 4
    local.get 1
    i64.load
    local.set 5
    block  ;; label = @1
      block  ;; label = @2
        block  ;; label = @3
          local.get 3
          i32.const 1
          i32.sub
          br_table 0 (;@3;) 1 (;@2;) 2 (;@1;)
        end
        local.get 0
        local.get 5
        local.get 4
        call $fn_69
        return
      end
      local.get 0
      local.get 5
      local.get 4
      call $via_QTS_IsEqual_553
      return
    end
    local.get 5
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 5
      i32.wrap_i64
      local.tee 1
      local.get 1
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 4
    i64.const -38654705664
    i64.ge_u
    if  ;; label = @1
      local.get 4
      i32.wrap_i64
      local.tee 1
      local.get 1
      i32.load
      i32.const 1
      i32.add
      i32.store
    end
    local.get 0
    local.get 5
    local.get 4
    i32.const 0
    call $fn_162)
