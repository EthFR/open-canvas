  ;; Function 11339
  ;; Exports: mi = pencil_pdf_dispose
  (func $pencil_pdf_dispose (type 0) (param $pdf i32)
    (local i32 i32)
    local.get $pdf
    i32.load offset=20
    local.tee 1
    local.get 1
    i32.load
    i32.load offset=24
    call_indirect (type 0)
    local.get 1
    i64.const 8589934592
    i64.store offset=8 align=4
    block  ;; label = @1
      block  ;; label = @2
        local.get $pdf
        i32.load offset=20
        local.tee 1
        i32.eqz
        br_if 0 (;@2;)
        local.get 1
        i32.load offset=4
        local.tee 2
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 1
        local.get 2
        i32.const 1
        i32.sub
        i32.store offset=4
        local.get 2
        i32.const 1
        i32.ne
        br_if 0 (;@2;)
        local.get 1
        local.get 1
        i32.load
        i32.load offset=8
        call_indirect (type 0)
      end
      local.get $pdf
      i32.const 893264
      i32.store
      local.get $pdf
      i32.load offset=8
      local.set 1
      local.get $pdf
      i32.const 0
      i32.store offset=8
      local.get 1
      if  ;; label = @2
        local.get 1
        call $free
      end
      local.get $pdf
      call $free
      return
    end
    call $fn_407
    unreachable)
