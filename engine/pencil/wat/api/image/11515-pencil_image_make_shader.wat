  ;; Function 11515
  ;; Exports: ef = pencil_image_make_shader
  (func $pencil_image_make_shader (type 12) (param i32 i32 i32 i32 i32 i32) (result i32)
    (local i32 f32 v128)
    global.get 0
    i32.const 80
    i32.sub
    local.tee 6
    global.set 0
    local.get 6
    local.get 4
    i32.store offset=76
    local.get 6
    local.get 3
    i32.store offset=72
    local.get 6
    i64.const 0
    i64.store offset=64 align=4
    i32.const 0
    local.set 4
    local.get 6
    i32.const 0
    i32.store8 offset=60
    local.get 6
    i32.const 0
    i32.store offset=56
    local.get 6
    i64.const 69784829952
    i64.store offset=48
    local.get 6
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=32
    local.get 6
    v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
    v128.store offset=16
    local.get 6
    i32.const 12
    i32.add
    local.get 0
    local.get 1
    local.get 2
    local.get 6
    i32.const 56
    i32.add
    local.get 5
    if (result i32)  ;; label = @1
      local.get 5
      f32.load offset=32
      local.set 7
      local.get 6
      local.get 5
      v128.load align=4
      v128.store offset=16
      local.get 5
      v128.load offset=16 align=4
      local.set 8
      local.get 6
      i32.const 128
      i32.store offset=52
      local.get 6
      local.get 7
      f32.store offset=48
      local.get 6
      local.get 8
      v128.store offset=32
      local.get 6
      i32.const 16
      i32.add
    else
      i32.const 0
    end
    call $fn_2120
    local.get 6
    i32.load offset=12
    local.get 6
    i32.const 80
    i32.add
    global.set 0)
