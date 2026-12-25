  ;; Function 1112
  ;; Exports: D = QTS_RuntimeSetMaxStackSize
  (func $QTS_RuntimeSetMaxStackSize (type 0) (param $runtime i32) (param $size i32)
    local.get $runtime
    local.get $size
    i32.store offset=120
    local.get $runtime
    local.get $size
    if (result i32)  ;; label = @1
      local.get $runtime
      i32.load offset=124
      local.get $size
      i32.sub
    else
      i32.const 0
    end
    i32.store offset=128)
