  ;; Function 11455
  ;; Exports: og = pencil_paragraph_get_word_boundary
  (func $pencil_paragraph_get_word_boundary (type 4) (param i32 i32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 8
    i32.add
    local.get 0
    local.get 1
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 4)
    local.get 2
    local.get 3
    i32.load offset=8
    i32.store
    local.get 2
    local.get 3
    i32.load offset=12
    i32.store offset=4
    local.get 3
    i32.const 16
    i32.add
    global.set 0)
