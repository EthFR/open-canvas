  ;; Function 11644
  ;; Runtime behavior inferred from the binding and instructions
  ;; Exports: sk = stack_allocate
  (func $stack_allocate (type 1) (param $size i32) (result i32)
    global.get 0
    local.get $size
    i32.sub
    i32.const -16
    i32.and
    local.tee $size
    global.set 0
    local.get $size)
