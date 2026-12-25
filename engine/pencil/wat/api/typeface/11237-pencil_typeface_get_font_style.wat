  ;; Function 11237
  ;; Exports: ak = pencil_typeface_get_font_style
  (func $pencil_typeface_get_font_style (type 2) (param i32 i32)
    local.get 1
    local.get 0
    local.get 0
    i32.load
    i32.load offset=20
    call_indirect (type 1)
    local.tee 0
    i32.const 24
    i32.shr_u
    i32.store offset=8
    local.get 1
    local.get 0
    i32.const 65535
    i32.and
    i32.store
    local.get 1
    local.get 0
    i32.const 16
    i32.shr_u
    i32.const 255
    i32.and
    i32.store offset=4)
