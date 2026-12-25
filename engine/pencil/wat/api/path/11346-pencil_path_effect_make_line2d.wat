  ;; Function 11346
  ;; Exports: fi = pencil_path_effect_make_line2d
  (func $pencil_path_effect_make_line2d (type 82) (param f32 i32) (result i32)
    (local i32 i32 i32 v128 v128 f32)
    global.get 0
    i32.const -64
    i32.add
    local.tee 2
    global.set 0
    local.get 1
    f32.load offset=32
    local.set 7
    local.get 2
    local.get 1
    v128.load align=4
    v128.store offset=16
    local.get 1
    v128.load offset=16 align=4
    local.set 5
    local.get 2
    i32.const 128
    i32.store offset=52
    local.get 2
    local.get 7
    f32.store offset=48
    local.get 2
    local.get 5
    v128.store offset=32
    i32.const 0
    local.set 1
    global.get 0
    i32.const 48
    i32.sub
    local.tee 3
    global.set 0
    local.get 0
    f32.const 0x0p+0 (;=0;)
    f32.ge
    if  ;; label = @1
      i32.const 96
      call $allocate_or_abort_207
      local.tee 1
      i32.const 1
      i32.store offset=4
      local.get 1
      i32.const 941236
      i32.store
      local.get 1
      local.get 2
      i64.load offset=16 align=4
      i64.store offset=8 align=4
      local.get 2
      v128.load offset=40 align=4
      local.set 5
      local.get 2
      v128.load offset=24 align=4
      local.set 6
      local.get 1
      i64.const 69784829952
      i64.store offset=80 align=4
      local.get 1
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=64 align=4
      local.get 1
      v128.const i32x4 0x3f800000 0x00000000 0x00000000 0x00000000
      v128.store offset=48 align=4
      local.get 1
      local.get 6
      v128.store offset=16 align=4
      local.get 1
      local.get 5
      v128.store offset=32 align=4
      local.get 3
      i32.const 4
      i32.add
      local.get 1
      i32.const 8
      i32.add
      call $fn_303
      local.get 3
      i32.load8_u offset=44
      local.tee 4
      i32.const 1
      i32.eq
      if  ;; label = @2
        local.get 1
        i32.const 48
        i32.add
        local.get 3
        v128.load offset=4 align=4
        v128.store align=4
        local.get 1
        local.get 3
        i64.load offset=36 align=4
        i64.store offset=80 align=4
        local.get 1
        local.get 3
        v128.load offset=20 align=4
        v128.store offset=64 align=4
      end
      local.get 1
      local.get 0
      f32.store offset=92
      local.get 1
      local.get 4
      i32.store8 offset=88
      local.get 1
      i32.const 941164
      i32.store
    end
    local.get 2
    local.get 1
    i32.store offset=12
    local.get 3
    i32.const 48
    i32.add
    global.set 0
    local.get 2
    i32.load offset=12
    local.get 2
    i32.const -64
    i32.sub
    global.set 0)
