  ;; Function 11548
  ;; Exports: we = pencil_contour_measure_iter_next
  (func $pencil_contour_measure_iter_next (type 1) (param $contour_measure_iter i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 12
    i32.add
    local.get $contour_measure_iter
    call $via_contour_measure_iter_next_3351
    local.get 1
    i32.load offset=12
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
