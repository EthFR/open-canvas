  ;; Function 1160
  ;; Runtime behavior inferred from the binding and instructions
  ;; Exports: tb = asyncify_start_unwind
  (func $asyncify_start_unwind (type 9) (param $statePointer i32)
    i32.const 1
    global.set 1
    local.get $statePointer
    global.set 2
    global.get 2
    i32.load
    global.get 2
    i32.load offset=4
    i32.gt_u
    if  ;; label = @1
      unreachable
    end)
