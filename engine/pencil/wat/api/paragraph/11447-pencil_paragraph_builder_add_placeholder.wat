  ;; Function 11447
  ;; Exports: wg = pencil_paragraph_builder_add_placeholder
  (func $pencil_paragraph_builder_add_placeholder (type 268) (param i32 f32 f32 i32 i32 f32)
    (local i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 5
    f32.store offset=28
    local.get 6
    local.get 4
    i32.store offset=24
    local.get 6
    local.get 3
    i32.store offset=20
    local.get 6
    local.get 2
    f32.store offset=16
    local.get 6
    local.get 1
    f32.store offset=12
    local.get 0
    local.get 6
    i32.const 12
    i32.add
    local.get 0
    i32.load
    i32.load offset=32
    call_indirect (type 2)
    local.get 6
    i32.const 32
    i32.add
    global.set 0)
