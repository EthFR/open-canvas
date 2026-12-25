  ;; Function 11470
  ;; Exports: fg = pencil_paragraph_get_glyph_position_at_coord
  (func $pencil_paragraph_get_glyph_position_at_coord (type 146) (param i32 f32 f32 i32)
    (local i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i32.const 8
    i32.add
    local.get 0
    local.get 1
    local.get 2
    local.get 0
    i32.load
    i32.load offset=28
    call_indirect (type 30)
    local.get 3
    local.get 4
    i32.load offset=8
    i32.store
    local.get 3
    local.get 4
    i32.load offset=12
    i32.store offset=4
    local.get 4
    i32.const 16
    i32.add
    global.set 0)
