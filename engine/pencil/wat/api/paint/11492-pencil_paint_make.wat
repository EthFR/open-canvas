  ;; Function 11492
  ;; Exports: wf = pencil_paint_make
  (func $pencil_paint_make (type 19) (result i32)
    (local i32)
    i32.const 52
    call $allocate_or_abort_207
    local.tee 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store align=4
    local.get 0
    i32.const 0
    i32.store offset=48
    local.get 0
    i64.const 4647714815446351872
    i64.store offset=40 align=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=16 align=4
    local.get 0
    i64.const 4575657221408423936
    i64.store offset=32 align=4
    local.get 0)
