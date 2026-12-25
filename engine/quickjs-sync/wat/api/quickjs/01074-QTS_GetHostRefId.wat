  ;; Function 1074
  ;; Exports: J = QTS_GetHostRefId
  (func $QTS_GetHostRefId (type 4) (param i32) (result i32)
    (local i32 i64)
    block  ;; label = @1
      local.get 0
      i64.load
      local.tee 2
      i64.const -4294967296
      i64.lt_u
      br_if 0 (;@1;)
      i32.const 88756
      i32.load
      local.get 2
      i32.wrap_i64
      local.tee 0
      i32.load16_u offset=6
      i32.ne
      br_if 0 (;@1;)
      local.get 0
      i32.load offset=32
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 0
      i32.load
      local.set 1
    end
    local.get 1)
