  ;; Function 11338
  ;; Exports: ki = pencil_pdf_end_page
  (func $pencil_pdf_end_page (type 0) (param $pdf i32)
    local.get $pdf
    i32.load offset=20
    local.tee $pdf
    i32.load offset=12
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get $pdf
      i32.const 0
      i32.store offset=12
      local.get $pdf
      local.get $pdf
      i32.load
      i32.load offset=16
      call_indirect (type 0)
    end)
