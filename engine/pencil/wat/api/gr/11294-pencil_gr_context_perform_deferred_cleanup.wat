  ;; Function 11294
  ;; Exports: Yi = pencil_gr_context_perform_deferred_cleanup
  (func $pencil_gr_context_perform_deferred_cleanup (type 4) (param i32 i32 i32)
    (local i64 i64 i32)
    local.get 1
    i64.extend_i32_s
    local.set 3
    local.get 2
    i32.const 0
    i32.ne
    local.set 5
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 0
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 1)
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.load offset=60
      local.tee 2
      if  ;; label = @2
        local.get 2
        local.get 2
        i32.load
        i32.load offset=68
        call_indirect (type 0)
      end
      local.get 0
      i32.load offset=84
      call $fn_3730
      call $fn_1575
      local.set 4
      local.get 0
      i32.load offset=64
      call $fn_1587
      local.get 0
      i32.load offset=64
      local.get 1
      local.get 4
      local.get 3
      i64.const -1000000
      i64.mul
      i64.add
      i64.store offset=8
      local.get 1
      i32.const 8
      i32.add
      local.get 5
      call $fn_3705
      local.get 0
      i32.load offset=8
      i32.load offset=124
      call $fn_6409
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0)
