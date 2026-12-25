  ;; Function 11302
  ;; Exports: Zi = pencil_gr_context_flush
  (func $pencil_gr_context_flush (type 0) (param $gr_context i32)
    (local i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=8
    local.get 1
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 1
    i32.const 14
    i32.add
    local.get $gr_context
    local.get 1
    i32.const 16
    i32.add
    call $fn_6205
    local.get 1
    i32.const 48
    i32.add
    global.set 0)
