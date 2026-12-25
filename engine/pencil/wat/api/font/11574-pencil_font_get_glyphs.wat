  ;; Function 11574
  ;; Exports: se = pencil_font_get_glyphs
  (func $pencil_font_get_glyphs (type 11) (param i32 i32 i32 i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 5
    i32.store offset=12
    local.get 6
    local.get 4
    i32.store offset=8
    block  ;; label = @1
      local.get 4
      i32.eqz
      if  ;; label = @2
        local.get 5
        i32.eqz
        br_if 1 (;@1;)
        call $fn_631
        unreachable
      end
      local.get 5
      i32.const 2147483647
      i32.lt_u
      br_if 0 (;@1;)
      call $fn_613
      unreachable
    end
    local.get 6
    local.get 6
    i64.load offset=8 align=4
    i64.store
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    local.get 6
    call $fn_1128
    drop
    local.get 6
    i32.const 16
    i32.add
    global.set 0)
