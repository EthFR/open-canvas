  ;; Function 11576
  ;; Exports: be = pencil_font_dispose
  (func $pencil_font_dispose (type 0) (param $font i32)
    (local i32 i32)
    block  ;; label = @1
      local.get $font
      if  ;; label = @2
        block  ;; label = @3
          local.get $font
          i32.load
          local.tee 1
          i32.eqz
          br_if 0 (;@3;)
          local.get 1
          i32.load offset=4
          local.tee 2
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get 1
          local.get 2
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get 2
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get 1
          local.get 1
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get $font
        call $free
      end
      return
    end
    call $fn_407
    unreachable)
