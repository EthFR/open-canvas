  ;; Function 11386
  ;; Exports: uh = pencil_path_copy
  (func $pencil_path_copy (type 1) (param $path i32) (result i32)
    (local i32 i32)
    i32.const 8
    call $allocate_or_abort_207
    local.set 1
    local.get $path
    i32.load
    local.tee 2
    if  ;; label = @1
      local.get 2
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 1
    local.get 2
    i32.store
    local.get 1
    local.get $path
    i32.load16_u offset=4
    i32.store16 offset=4
    local.get 1)
