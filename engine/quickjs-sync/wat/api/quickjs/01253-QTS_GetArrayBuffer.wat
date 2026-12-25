  ;; Function 1253
  ;; Exports: aa = QTS_GetArrayBuffer
  (func $QTS_GetArrayBuffer (type 3) (param i32 i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      local.get 0
      local.get 2
      i32.const 12
      i32.add
      local.get 1
      i64.load
      call $fn_579
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 2
      i32.load offset=12
      local.tee 1
      call $malloc
      local.tee 0
      i32.eqz
      br_if 0 (;@1;)
      local.get 1
      if  ;; label = @2
        local.get 0
        local.get 4
        local.get 1
        memory.copy
      end
      local.get 0
      local.set 3
    end
    local.get 2
    i32.const 16
    i32.add
    global.set 0
    local.get 3)
