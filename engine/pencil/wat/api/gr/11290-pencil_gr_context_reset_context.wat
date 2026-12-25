  ;; Function 11290
  ;; Exports: nj = pencil_gr_context_reset_context
  (func $pencil_gr_context_reset_context (type 2) (param i32 i32)
    local.get 0
    i32.load offset=60
    local.tee 0
    local.get 0
    i32.load offset=12
    local.get 1
    i32.or
    i32.store offset=12)
