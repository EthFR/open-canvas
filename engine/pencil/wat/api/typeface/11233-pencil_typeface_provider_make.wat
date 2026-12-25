  ;; Function 11233
  ;; Exports: hk = pencil_typeface_provider_make
  (func $pencil_typeface_provider_make (type 19) (result i32)
    (local i32)
    i32.const 40
    call $allocate_or_abort_207
    local.tee 0
    i32.const 1852928
    i32.store
    local.get 0
    i32.const 1
    i32.store offset=4
    local.get 0
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store offset=8 align=4
    local.get 0
    i64.const 4294967296
    i64.store offset=32 align=4
    local.get 0
    i64.const 1065353216
    i64.store offset=24 align=4
    local.get 0)
