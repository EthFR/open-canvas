  ;; Function 11274
  ;; Exports: zj = pencil_text_blob_dispose
  (func $pencil_text_blob_dispose (type 0) (param $text_blob i32)
    (local i32)
    local.get $text_blob
    local.get $text_blob
    i32.load
    local.tee 1
    i32.const 1
    i32.sub
    i32.store
    local.get 1
    i32.const 1
    i32.eq
    if  ;; label = @1
      local.get $text_blob
      i32.const 1
      i32.store
      local.get $text_blob
      call $fn_756
      call $free_if_nonzero_208
    end)
