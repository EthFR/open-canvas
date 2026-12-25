  ;; Function 11351
  ;; Exports: Qh = pencil_path_write_to_memory
  (func $pencil_path_write_to_memory (type 3) (param $path i32) (param $lengthOut i32) (result i32)
    local.get $lengthOut
    local.get $path
    local.get $path
    i32.const 0
    call $via_path_write_to_memory_2500
    call $malloc
    local.tee $path
    call $via_path_write_to_memory_2500
    i32.store
    local.get $path)
