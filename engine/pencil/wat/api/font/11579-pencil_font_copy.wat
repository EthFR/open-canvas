  ;; Function 11579
  ;; Exports: ae = pencil_font_copy
  (func $pencil_font_copy (type 1) (param $font i32) (result i32)
    (local i32 i32 i32)
    i32.const 20
    call $allocate_or_abort_207
    local.set 1
    block  ;; label = @1
      local.get $font
      i32.load
      local.tee 2
      if  ;; label = @2
        local.get 2
        i32.load offset=4
        local.tee 3
        i32.const 0
        i32.le_s
        br_if 1 (;@1;)
        local.get 2
        local.get 3
        i32.const 1
        i32.add
        i32.store offset=4
      end
      local.get 1
      local.get 2
      i32.store
      local.get 1
      local.get $font
      i64.load offset=4 align=4
      i64.store offset=4 align=4
      local.get 1
      local.get $font
      i64.load offset=11 align=1
      i64.store offset=11 align=1
      local.get 1
      return
    end
    call $fn_479
    unreachable)
