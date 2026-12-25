  ;; Function 11292
  ;; Exports: Xi = pencil_gr_context_purge_unlocked_resources
  (func $pencil_gr_context_purge_unlocked_resources (type 2) (param i32 i32)
    local.get 0
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 1)
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=64
      i32.const 0
      local.get 1
      i32.const 0
      i32.ne
      call $fn_3705
      local.get 0
      i32.load offset=64
      call $fn_1587
      local.get 0
      i32.load offset=8
      i32.load offset=124
      call $fn_6409
      local.get 0
      i32.load offset=60
      local.tee 0
      local.get 0
      i32.load
      i32.load offset=84
      call_indirect (type 0)
    end)
