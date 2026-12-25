  ;; Function 11354
  ;; Exports: Jh = pencil_path_simplify
  (func $pencil_path_simplify (type 1) (param $path i32) (result i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 4
    i32.add
    local.tee 2
    local.get $path
    call $fn_4223
    i32.const 0
    local.set $path
    block  ;; label = @1
      local.get 1
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      i32.const 8
      call $allocate_or_abort_207
      local.set $path
      local.get 2
      i32.load
      local.set 3
      local.get 2
      i32.const 0
      i32.store
      local.get $path
      local.get 3
      i32.store
      local.get $path
      local.get 2
      i32.load16_u offset=4
      i32.store16 offset=4
      local.get 1
      i32.load8_u offset=12
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 2
      call $fn_217
      drop
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get $path)
