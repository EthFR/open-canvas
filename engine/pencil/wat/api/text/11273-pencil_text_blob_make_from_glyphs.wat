  ;; Function 11273
  ;; Exports: xj = pencil_text_blob_make_from_glyphs
  (func $pencil_text_blob_make_from_glyphs (type 5) (param i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.get 0
    local.get 1
    i32.const 1
    i32.shl
    local.get 2
    i32.const 3
    call $fn_5483
    local.get 3
    i32.load offset=12
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
