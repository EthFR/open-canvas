  ;; Function 11281
  ;; Exports: oj = pencil_surface_image_info
  (func $pencil_surface_image_info (type 2) (param i32 i32)
    (local i32 i32)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 2
    global.set 0
    local.get 2
    i32.const 12
    i32.add
    local.tee 3
    local.get 0
    local.get 0
    i32.load
    i32.load offset=12
    call_indirect (type 2)
    local.get 1
    local.get 2
    i32.load offset=24
    i32.store
    local.get 1
    local.get 2
    i32.load offset=28
    i32.store offset=4
    local.get 1
    local.get 2
    i32.load offset=16
    i32.store offset=8
    local.get 1
    local.get 2
    i32.load offset=20
    i32.store offset=12
    local.get 1
    local.get 3
    i32.load
    if (result i32)  ;; label = @1
      local.get 2
      i32.load offset=12
      call $via_surface_image_info_2483
      i32.const 1
      i32.xor
    else
      i32.const 0
    end
    i32.store offset=16
    local.get 2
    i32.const 12
    i32.add
    call $fn_211
    drop
    local.get 2
    i32.const 32
    i32.add
    global.set 0)
