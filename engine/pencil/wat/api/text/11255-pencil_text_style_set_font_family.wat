  ;; Function 11255
  ;; Exports: Lj = pencil_text_style_set_font_family
  (func $pencil_text_style_set_font_family (type 4) (param $textStyle i32) (param $utf8 i32) (param $byteLength i32)
    (local i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 12
    i32.add
    local.get $utf8
    local.get $byteLength
    call $fn_592
    local.set $byteLength
    i32.const 4
    call $allocate_or_abort_207
    local.set 3
    block  ;; label = @1
      local.get $byteLength
      i32.load
      local.tee $utf8
      i32.eqz
      br_if 0 (;@1;)
      local.get $utf8
      i32.const 1853300
      i32.eq
      br_if 0 (;@1;)
      local.get $utf8
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
    end
    local.get 3
    local.get $utf8
    i32.store
    local.get $byteLength
    call $fn_209
    drop
    local.get $textStyle
    i32.load offset=24
    local.tee $utf8
    if  ;; label = @1
      local.get $utf8
      local.set 4
      local.get $textStyle
      i32.load offset=28
      local.tee $byteLength
      local.get $utf8
      i32.ne
      if  ;; label = @2
        loop  ;; label = @3
          local.get $utf8
          local.get $byteLength
          i32.const 4
          i32.sub
          call $fn_209
          local.tee $byteLength
          i32.ne
          br_if 0 (;@3;)
        end
        local.get $textStyle
        i32.load offset=24
        local.set 4
      end
      local.get $textStyle
      local.get $utf8
      i32.store offset=28
      local.get $textStyle
      i32.load offset=32
      drop
      local.get 4
      call $free
    end
    local.get $textStyle
    local.get 3
    i32.store offset=24
    local.get $textStyle
    local.get 3
    i32.const 4
    i32.add
    local.tee $utf8
    i32.store offset=32
    local.get $textStyle
    local.get $utf8
    i32.store offset=28
    local.get 5
    i32.const 16
    i32.add
    global.set 0)
