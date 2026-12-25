  ;; Function 11301
  ;; Exports: $i = pencil_gr_context_flush_and_submit
  (func $pencil_gr_context_flush_and_submit (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 48
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=32 align=8
    local.get 2
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=8
    local.get 2
    i32.const 14
    i32.add
    local.get 0
    local.get 2
    i32.const 16
    i32.add
    local.tee 3
    call $fn_6205
    local.get 2
    i64.const 0
    i64.store offset=24
    local.get 2
    i32.const 0
    i32.store8 offset=17
    local.get 2
    local.get 1
    i32.const 0
    i32.ne
    i32.store8 offset=16
    local.get 0
    local.get 3
    call $fn_3741
    drop
    local.get 2
    i32.const 48
    i32.add
    global.set 0)
