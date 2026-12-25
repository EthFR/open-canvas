  ;; Function 1157
  ;; Runtime behavior inferred from the binding and instructions
  ;; Exports: wb = asyncify_stop_rewind
  (func $asyncify_stop_rewind (type 30)
    i32.const 0
    global.set 1
    global.get 2
    i32.load
    global.get 2
    i32.load offset=4
    i32.gt_u
    if  ;; label = @1
      unreachable
    end)
