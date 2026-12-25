  ;; Function 11586
  ;; Exports: Td = pencil_color_filter_make_blend
  (func $pencil_color_filter_make_blend (type 144) (param f32 f32 f32 f32 i32) (result i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 5
    global.set 0
    local.get 5
    local.get 3
    f32.store offset=28
    local.get 5
    local.get 2
    f32.store offset=24
    local.get 5
    local.get 1
    f32.store offset=20
    local.get 5
    local.get 0
    f32.store offset=16
    local.get 5
    i32.const 0
    i32.store offset=8
    local.get 5
    i32.const 12
    i32.add
    local.get 5
    i32.const 16
    i32.add
    local.get 5
    i32.const 8
    i32.add
    local.get 4
    call $fn_1738
    block  ;; label = @1
      local.get 5
      i32.load offset=8
      local.tee 4
      i32.eqz
      br_if 0 (;@1;)
      local.get 4
      local.get 4
      i32.load
      local.tee 6
      i32.const 1
      i32.sub
      i32.store
      local.get 6
      i32.const 1
      i32.ne
      br_if 0 (;@1;)
      local.get 4
      i32.const 1
      i32.store
      local.get 4
      call $free
    end
    local.get 5
    i32.load offset=12
    local.get 5
    i32.const 32
    i32.add
    global.set 0)
