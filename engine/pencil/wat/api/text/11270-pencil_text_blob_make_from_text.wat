  ;; Function 11270
  ;; Exports: wj = pencil_text_blob_make_from_text
  (func $pencil_text_blob_make_from_text (type 8) (param i32 i32 i32 i32) (result i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 12
    i32.add
    local.get 0
    local.get 1
    local.get 2
    local.get 3
    call $fn_5483
    local.get 4
    i32.load offset=12
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
