  ;; Function 11517
  ;; Exports: cf = pencil_image_get_image_info
  (func $pencil_image_get_image_info (type 2) (param i32 i32)
    (local i32 i32 i32 i64)
    global.get 0
    i32.const 32
    i32.sub
    local.tee 3
    global.set 0
    local.get 3
    i32.const 12
    i32.add
    local.set 2
    local.get 0
    i32.load offset=8
    local.tee 4
    if  ;; label = @1
      local.get 4
      i32.const 1
      i32.atomic.rmw.add
      drop
    end
    local.get 2
    local.get 4
    i32.store
    local.get 2
    local.get 0
    i64.load offset=12 align=4
    i64.store offset=4 align=4
    local.get 2
    local.get 0
    i64.load offset=20 align=4
    local.tee 5
    i64.store offset=12 align=4
    local.get 1
    local.get 5
    i64.store align=4
    local.get 1
    local.get 2
    i32.load offset=4
    i32.store offset=8
    local.get 1
    local.get 2
    i32.load offset=8
    i32.store offset=12
    local.get 2
    call $fn_211
    drop
    local.get 3
    i32.const 32
    i32.add
    global.set 0)
