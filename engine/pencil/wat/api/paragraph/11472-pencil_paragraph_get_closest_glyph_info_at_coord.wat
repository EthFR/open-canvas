  ;; Function 11472
  ;; Exports: kg = pencil_paragraph_get_closest_glyph_info_at_coord
  (func $pencil_paragraph_get_closest_glyph_info_at_coord (type 42) (param i32 f32 f32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 4
    global.set 0
    local.get 4
    i64.const 0
    i64.store offset=16
    local.get 4
    v128.const i32x4 0x00000000 0x00000000 0x00000000 0x00000000
    v128.store
    local.get 0
    local.get 1
    local.get 2
    local.get 4
    local.get 0
    i32.load
    i32.load offset=120
    call_indirect (type 42)
    if  ;; label = @1
      local.get 3
      local.get 4
      v128.load
      v128.store align=4
      local.get 3
      local.get 4
      i32.load offset=16
      i32.store offset=16
      local.get 3
      local.get 4
      i32.load offset=20
      i32.store offset=20
      local.get 3
      local.get 4
      i32.load offset=24
      i32.store offset=24
      local.get 3
      local.get 4
      i32.load8_u offset=28
      i32.store offset=28
      i32.const 1
      local.set 5
    end
    local.get 4
    i32.const 32
    i32.add
    global.set 0
    local.get 5)
