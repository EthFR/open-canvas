  ;; Function 11554
  ;; Exports: ce = pencil_font_set_typeface
  (func $pencil_font_set_typeface (type 2) (param $font i32) (param $typeface i32)
    (local i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    block  ;; label = @1
      block  ;; label = @2
        local.get $typeface
        if  ;; label = @3
          local.get $typeface
          i32.load offset=4
          local.tee 3
          i32.const 0
          i32.le_s
          br_if 1 (;@2;)
          local.get $typeface
          local.get 3
          i32.const 1
          i32.add
          i32.store offset=4
        end
        local.get 2
        local.get $typeface
        i32.store offset=12
        local.get $font
        local.get 2
        i32.const 12
        i32.add
        call $via_font_set_typeface_1537
        block  ;; label = @3
          local.get 2
          i32.load offset=12
          local.tee $font
          i32.eqz
          br_if 0 (;@3;)
          local.get $font
          i32.load offset=4
          local.tee $typeface
          i32.const 0
          i32.le_s
          br_if 2 (;@1;)
          local.get $font
          local.get $typeface
          i32.const 1
          i32.sub
          i32.store offset=4
          local.get $typeface
          i32.const 1
          i32.ne
          br_if 0 (;@3;)
          local.get $font
          local.get $font
          i32.load
          i32.load offset=8
          call_indirect (type 0)
        end
        local.get 2
        i32.const 16
        i32.add
        global.set 0
        return
      end
      call $fn_479
      unreachable
    end
    call $fn_407
    unreachable)
