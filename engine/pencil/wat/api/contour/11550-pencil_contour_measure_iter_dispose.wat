  ;; Function 11550
  ;; Exports: xe = pencil_contour_measure_iter_dispose
  (func $pencil_contour_measure_iter_dispose (type 0) (param $contour_measure_iter i32)
    local.get $contour_measure_iter
    if  ;; label = @1
      local.get $contour_measure_iter
      call $via_contour_measure_iter_dispose_5255
      call $free
    end)
