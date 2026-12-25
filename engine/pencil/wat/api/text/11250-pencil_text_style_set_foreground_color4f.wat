  ;; Function 11250
  ;; Exports: Ej = pencil_text_style_set_foreground_color4f
  (func $pencil_text_style_set_foreground_color4f (type 46) (param $textStyle i32) (param $red f32) (param $green f32) (param $blue f32) (param $alpha f32)
    (local i32 i32 i32 i32 i32)
    global.get 0
    i32.const 128
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    i32.const 72
    i32.add
    local.tee 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 6
    i32.const 0
    i32.store offset=48
    local.get 6
    i64.const 4647714815446351872
    i64.store offset=40 align=4
    local.get 6
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 6
    i64.const 4575657221408423936
    i64.store offset=32 align=4
    local.get 6
    local.get 5
    local.get $alpha
    f32.store offset=68
    local.get 5
    local.get $blue
    f32.store offset=64
    local.get 5
    local.get $green
    f32.store offset=60
    local.get 5
    local.get $red
    f32.store offset=56
    local.get 6
    local.get 5
    i32.const 56
    i32.add
    i32.const 0
    call $fn_686
    local.get 5
    i32.const 4
    i32.add
    local.get 6
    call $fn_286
    local.set 6
    local.get $textStyle
    i32.const 1
    i32.store8 offset=148
    local.get $textStyle
    i32.const 152
    i32.add
    local.set 7
    block  ;; label = @1
      local.get $textStyle
      i32.load8_u offset=204
      local.tee 8
      i32.const 255
      i32.ne
      if  ;; label = @2
        local.get 8
        i32.eqz
        if  ;; label = @3
          local.get 7
          local.get 6
          call $fn_911
          br 2 (;@1;)
        end
        local.get 5
        i32.const 893608
        i64.load
        i64.store offset=56
        local.get 5
        i32.const 127
        i32.add
        local.get 7
        local.get 5
        i32.const 56
        i32.add
        local.get 8
        i32.const 2
        i32.shl
        i32.add
        i32.load
        call_indirect (type 2)
      end
      local.get $textStyle
      i32.const 255
      i32.store8 offset=204
      local.get 7
      local.get 6
      call $fn_643
      drop
      local.get $textStyle
      i32.const 0
      i32.store8 offset=204
    end
    local.get 6
    call $fn_249
    drop
    call $fn_249
    drop
    local.get 5
    i32.const 128
    i32.add
    global.set 0)
