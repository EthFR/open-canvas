  ;; Function 11340
  ;; Exports: li = pencil_pdf_close
  (func $pencil_pdf_close (type 0) (param $pdf i32)
    (local i32)
    local.get $pdf
    i32.load offset=20
    call $via_pdf_close_4217
    local.get $pdf
    i32.load offset=12
    local.tee 1
    if  ;; label = @1
      local.get $pdf
      i32.load offset=4
      local.get $pdf
      i32.load offset=8
      local.get 1
      call $host_p
      local.get $pdf
      i32.const 0
      i32.store offset=12
    end)
