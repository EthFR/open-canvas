  ;; Function 11500
  ;; Exports: Wf = pencil_paint_dispose
  (func $pencil_paint_dispose (type 0) (param $paint i32)
    local.get $paint
    if  ;; label = @1
      local.get $paint
      call $fn_249
      call $free
    end)
