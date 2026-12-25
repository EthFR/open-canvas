  ;; Function 11367
  ;; Exports: th = pencil_path_make_from_op
  (func $pencil_path_make_from_op (type 5) (param $firstPath i32) (param $secondPath i32) (param $operation i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 4
    i32.add
    local.tee 4
    local.get $firstPath
    local.get $secondPath
    local.get $operation
    call $via_path_make_from_op_1648
    i32.const 0
    local.set $operation
    block  ;; label = @1
      local.get 3
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      i32.const 8
      call $allocate_or_abort_207
      local.set $firstPath
      local.get 4
      i32.load
      local.set $secondPath
      local.get 4
      i32.const 0
      i32.store
      local.get $firstPath
      local.get $secondPath
      i32.store
      local.get $firstPath
      local.get 4
      i32.load16_u offset=4
      i32.store16 offset=4
      local.get $firstPath
      local.set $operation
      local.get 3
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      call $fn_217
      drop
    end
    local.get 3
    i32.const 16
    i32.add
    global.set 0
    local.get $operation)
