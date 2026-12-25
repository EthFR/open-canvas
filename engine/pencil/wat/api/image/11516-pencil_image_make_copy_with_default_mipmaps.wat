  ;; Function 11516
  ;; Exports: of = pencil_image_make_copy_with_default_mipmaps
  (func $pencil_image_make_copy_with_default_mipmaps (type 1) (param i32) (result i32)
    (local i32 i32 i32 i32)
    global.get 0
    i32.const 16
    i32.sub
    local.tee 2
    global.set 0
    global.get 0
    i32.const 16
    i32.sub
    local.tee 1
    global.set 0
    local.get 1
    i32.const 0
    i32.store offset=12
    local.get 2
    i32.const 12
    i32.add
    local.tee 3
    local.get 0
    local.get 1
    i32.const 12
    i32.add
    local.get 0
    i32.load
    i32.load offset=120
    call_indirect (type 4)
    local.get 1
    i32.load offset=12
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 0
      call $via_image_make_copy_with_default_mipmaps_287
    end
    local.get 3
    i32.load
    i32.eqz
    if  ;; label = @1
      local.get 0
      i32.const 1
      i32.atomic.rmw.add offset=4
      drop
      local.get 3
      local.get 0
      i32.store
    end
    local.get 1
    i32.const 16
    i32.add
    global.set 0
    local.get 2
    i32.load offset=12
    local.get 2
    i32.const 16
    i32.add
    global.set 0)
